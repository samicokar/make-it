# MakeIt — Antigravity Plugin

This thin local plugin connects Antigravity directly to [`../../../kit/`](../../../kit/) with **zero duplicate copies**:
- `skills` is a direct symlink to `../../../kit/skills` (one source of truth).
- No global always-on `rules/` file — skills load on demand so casual/non-MakeIt chats stay untouched.
- `helpers/` holds optional personal scripts (`codex_review.sh` and `bootstrap_project.sh`).
