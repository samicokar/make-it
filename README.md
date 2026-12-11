# MakeIt

A lean, reusable system for turning an idea into a working app, tool, website, or project with AI — built for non-technical makers.

## What's in This Folder

- **`kit/`** — The **100% shareable starter kit**. Plain text files that work in any AI tool (ChatGPT, Claude, Antigravity, Cursor, Codex, Windsurf) on macOS, Windows, Linux, or in a web browser. Zero personal info, zero tool lock-in.
- **`plugins/`** — Optional tool-specific shortcuts that point straight to `kit/` without duplicating it (e.g., `plugins/antigravity/`).
- **`INBOX.md`** — Landing pad for `makeit:` lessons captured across your projects before folding them into `kit/`.
- **`archive/`** — Historical workflow experiments preserved for reference only (never loaded as active rules).

## How to Share MakeIt With a Non-Technical Friend

Run `bash scripts/package_kit.sh` (or pass a version like `bash scripts/package_kit.sh 0.0.1`) to build a clean `dist/makeit-<version>.zip` ready to send. They unzip it, rename the folder to their idea, open it in their AI app (or upload the kit files into a web Project), and type:

> **Read START.md and help me explore my idea.**

## Updating MakeIt

1. Capture friction in any project by typing `makeit: <what felt off>`.
2. Collect useful lessons into `INBOX.md`.
3. Refine `kit/CORE.md` or the small guides in `kit/skills/` in this one home — prefer cutting or replacing old lines over growing the files.
