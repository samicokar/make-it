#!/usr/bin/env bash
# MakeIt Checkpoint — Zero-token local git save (and optional push) with built-in privacy guard.
# Reads optional .makeit-git.conf in the repo root. Local-only by default (never pushes unless --push is passed).
#
# Usage:
#   bash makeit-checkpoint.sh --check                  # Dry-run: show status + run privacy scan
#   bash makeit-checkpoint.sh "Add settings panel"     # Privacy scan + local-only git commit
#   bash makeit-checkpoint.sh "Add settings panel" --push
#   bash makeit-checkpoint.sh --push                   # Push existing local commits after privacy check
set -euo pipefail

# Handle macOS Command Line Tools cleanly when full Xcode is not installed
if [ ! -d "/Applications/Xcode.app" ] && [ -d "/Library/Developer/CommandLineTools" ]; then
  export DEVELOPER_DIR="/Library/Developer/CommandLineTools"
fi

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "ERROR: Run this inside a git project folder." >&2
  exit 1
fi

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

# Defaults (overridable via local .makeit-git.conf)
PROJECT_NAME="$(basename "$REPO_ROOT")"
DEFAULT_BRANCH="$(git symbolic-ref --short HEAD 2>/dev/null || echo main)"
REMOTES=""
EXTRA_LOCAL_ONLY=""

# Safe key=value config reader (never executes arbitrary shell code)
if [ -f "$REPO_ROOT/.makeit-git.conf" ]; then
  while IFS='=' read -r raw_key raw_val; do
    key="$(printf '%s' "$raw_key" | tr -d '[:space:]')"
    case "$key" in
      ""|\#*) continue ;;
      PROJECT_NAME)     PROJECT_NAME="$(printf '%s' "$raw_val" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e 's/^"//' -e 's/"$//')" ;;
      DEFAULT_BRANCH)   DEFAULT_BRANCH="$(printf '%s' "$raw_val" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e 's/^"//' -e 's/"$//')" ;;
      REMOTES)          REMOTES="$(printf '%s' "$raw_val" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e 's/^"//' -e 's/"$//')" ;;
      EXTRA_LOCAL_ONLY) EXTRA_LOCAL_ONLY="$(printf '%s' "$raw_val" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e 's/^"//' -e 's/"$//')" ;;
    esac
  done < "$REPO_ROOT/.makeit-git.conf"
fi

CHECK_ONLY=0
DO_PUSH=0
COMMIT_MSG=""

for arg in "$@"; do
  case "$arg" in
    --check) CHECK_ONLY=1 ;;
    --push)  DO_PUSH=1 ;;
    -h|--help)
      sed -n '2,9p' "$0"
      exit 0
      ;;
    *)
      if [ -z "$COMMIT_MSG" ]; then
        COMMIT_MSG="$arg"
      else
        COMMIT_MSG="$COMMIT_MSG $arg"
      fi
      ;;
  esac
done

LOCAL_ONLY_PATTERNS="BUILDBOOK.md .makeit-git.conf docs/anchor.md docs/vision.md docs/v1-contract.md docs/handoff.md docs/worklog.md docs/backlog.md docs/state.json scripts/codex_review.sh"
if [ -n "$EXTRA_LOCAL_ONLY" ]; then
  LOCAL_ONLY_PATTERNS="$LOCAL_ONLY_PATTERNS $EXTRA_LOCAL_ONLY"
fi

run_privacy_scan() {
  local mode="$1"    # staged | repo | history
  local range="${2:-}"
  local failed=0

  # 1. Check for local-only workflow files in staged set or commit history
  local file_list=""
  if [ "$mode" = "staged" ]; then
    file_list="$(git diff --cached --name-only)"
  elif [ "$mode" = "history" ]; then
    file_list="$(git log --name-only --pretty=format: $range | sort -u)"
  fi
  if [ -n "$file_list" ]; then
    for pat in $LOCAL_ONLY_PATTERNS; do
      if printf '%s\n' "$file_list" | grep -qxF "$pat"; then
        echo "BLOCKED (local-only file in $mode): $pat" >&2
        failed=1
      fi
    done
    if printf '%s\n' "$file_list" | grep -qxE "^(AGENTS\.md|CLAUDE\.md)$"; then
      echo "BLOCKED (root workflow pointer in $mode): AGENTS.md / CLAUDE.md" >&2
      failed=1
    fi
  fi

  # 2. Scan staged additions, tracked files, or full commit history for leaks
  local content=""
  if [ "$mode" = "staged" ]; then
    content="$(git diff --cached -U0 | grep '^+' | grep -v '^+++' || true)"
  elif [ "$mode" = "history" ]; then
    content="$(git log -p -U0 $range | grep '^+' | grep -v '^+++' || true)"
  else
    content="$(git grep -I -n '' 2>/dev/null || true)"
  fi

  local path_hits
  path_hits="$(printf '%s\n' "$content" | grep -niE '(/Users/[a-zA-Z0-9._-]+|C:\\Users\\[a-zA-Z0-9._-]+)' | grep -viE '(/Users/|C:\\Users\\)(<name>|example|yourname)' || true)"
  if [ -n "$path_hits" ]; then
    echo "BLOCKED (local home path found):" >&2
    printf '%s\n' "$path_hits" | head -n 5 >&2
    failed=1
  fi

  local email_hits
  email_hits="$(printf '%s\n' "$content" | grep -niE '[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}' | grep -viE '@users\.noreply\.github\.com|@example\.(com|org|net)' || true)"
  if [ -n "$email_hits" ]; then
    echo "BLOCKED (real email address found):" >&2
    printf '%s\n' "$email_hits" | head -n 5 >&2
    failed=1
  fi

  local secret_hits
  secret_hits="$(printf '%s\n' "$content" | grep -nE '(AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{20,}|glpat-[A-Za-z0-9_-]{20,}|sk-[A-Za-z0-9]{20,}|BEGIN (RSA|OPENSSH|EC|PGP) PRIVATE KEY)' || true)"
  if [ -n "$secret_hits" ]; then
    echo "BLOCKED (possible secret/key found):" >&2
    printf '%s\n' "$secret_hits" | head -n 5 >&2
    failed=1
  fi

  if [ "$failed" -ne 0 ]; then
    echo "PRIVACY CHECK FAILED — nothing was committed or pushed." >&2
    return 1
  fi
  return 0
}

echo "=== MakeIt Checkpoint: $PROJECT_NAME ($DEFAULT_BRANCH) ==="

if [ "$CHECK_ONLY" -eq 1 ]; then
  git status -sb
  run_privacy_scan "repo"
  echo "Privacy scan: PASS (dry-run only; nothing committed)."
  exit 0
fi

if [ -n "$COMMIT_MSG" ]; then
  PRIOR_TREE="$(git write-tree 2>/dev/null || true)"
  git add -A
  if git diff --cached --quiet; then
    echo "Nothing new to commit."
  else
    if ! run_privacy_scan "staged"; then
      if [ -n "$PRIOR_TREE" ]; then
        git read-tree "$PRIOR_TREE"
      else
        git reset -q
      fi
      exit 1
    fi
    git commit -m "$COMMIT_MSG"
    echo "Saved local checkpoint: $(git log -n 1 --oneline)"
  fi
elif [ "$DO_PUSH" -eq 0 ]; then
  echo "Provide a short commit message, --check, or --push. Example:" >&2
  echo "  bash makeit-checkpoint.sh \"Add volume slider\"" >&2
  exit 1
fi

if [ "$DO_PUSH" -eq 1 ]; then
  run_privacy_scan "repo"
  if [ -z "$REMOTES" ]; then
    REMOTES="$(git remote | tr '\n' ' ')"
  fi
  if [ -z "$(printf '%s' "$REMOTES" | tr -d '[:space:]')" ]; then
    echo "No git remotes configured — nothing pushed."
    exit 0
  fi
  for r in $REMOTES; do
    if git rev-parse --verify "refs/remotes/$r/$DEFAULT_BRANCH" >/dev/null 2>&1; then
      run_privacy_scan "history" "$r/$DEFAULT_BRANCH..$DEFAULT_BRANCH"
    else
      run_privacy_scan "history" "$DEFAULT_BRANCH"
    fi
  done
  for r in $REMOTES; do
    echo "Pushing $DEFAULT_BRANCH to $r..."
    git push "$r" "$DEFAULT_BRANCH"
  done
  echo "Push complete."
fi
