#!/usr/bin/env bash
# MakeIt 1-shot, strictly read-only second-opinion review via OpenAI Codex CLI.
# Defaults to balanced (medium) reasoning effort; set CODEX_REASONING=high for major audits.
# Usage: bash codex_review.sh [optional focus note]
set -euo pipefail

if ! command -v codex >/dev/null 2>&1; then
  echo "ERROR: 'codex' CLI not installed." >&2
  exit 1
fi

FOCUS="${1:-Review the current uncommitted git diff in this repository.}"
REASONING="${CODEX_REASONING:-medium}"

PROMPT=$(cat <<EOF
Act as a strictly read-only, 1-shot reviewer.

Task: ${FOCUS}

REVIEW METHOD:
1. Read each changed or in-scope function in full (do not just grep).
2. Check bounds, error/cleanup paths, async/state races, and safety/privacy guarantees.
3. If an issue cannot be proven from the code shown, say UNDETERMINED rather than guessing.

HARD ANTI-WEEDS RULES (MUST OBEY):
1. Report ONLY CRITICAL or HIGH blockers:
   - CRITICAL: crashes, data loss/corruption, privacy/security leaks, touching real user data.
   - HIGH: wrong logic/results, broken user-facing behavior, broken invariants/tests.
2. FORBIDDEN: Do NOT report style nits, naming preferences, minor refactors, or "could be cleaner" ideas.
3. Keep your entire response under 20 lines.
4. Output format:
   VERDICT: PASS or NEEDS_FIX
   - [CRITICAL|HIGH] file:line — one-sentence problem + one-sentence fix.
   (If none exist, write "VERDICT: PASS" and "No CRITICAL or HIGH issues found." and stop.)
EOF
)

exec codex exec --sandbox read-only -c 'approval_policy="never"' -c "model_reasoning_effort=\"${REASONING}\"" "${PROMPT}"
