---
name: makeit-ship
description: >-
  Prepare a project to share with friends or push online: run a cold privacy
  audit, confirm version number with the Maker, verify a clean bundle, and
  write a short plain-English tester guide. Use when the Maker asks to share,
  package, release, or push a project online.
---

# MakeIt Ship — Safe Packaging, Privacy Check & Sharing

Follow [CORE.md](../../CORE.md). **Never push online, publish, or invent a release version without the Maker's explicit yes.**

## 1. Clarify Local vs. Online & Version Timing
- State clearly whether this step is **local-only** (building/saving on this computer) or **online** (pushing to GitHub/GitLab or uploading a shareable build).
- **Commit freely, release on purpose:** Everyday slices just get normal commits on the same version number. Only bump the version (and optionally tag a milestone/release) when the Maker says they're ready to cut a release — never bump automatically on every slice.
- Ask the Maker for the version number when cutting a release (propose the bump size, e.g. `0.0.1 → 0.0.2`, never invent it silently).

## 2. Cold Adversarial Privacy & Leak Check (Mandatory Before Any Online Push or Share)
Scan every file that will be shared or pushed (and git history/tags if pushing a repo) for:
- Real email addresses (use a private noreply email for git commits).
- Local computer usernames, home folder paths (e.g. `/Users/<name>` or `C:\Users\<name>`), or machine hostnames.
- API keys, tokens, secrets, or personal data/databases.
- Internal MakeIt workflow notes (`AGENTS.md`, `CLAUDE.md`, `docs/handoff.md`, `docs/worklog.md`, `docs/backlog.md`, `docs/anchor.md`, `docs/state.json`) that should stay local-only.

**Any leak is a hard STOP.** Report what was found in plain English and fix it before sharing.

## 3. Clean Build & One-Page Tester Guide
- Package only the clean files needed to run (exclude internal notes, build junk, and personal test data).
- Test the packaged copy cleanly outside the dev folder if possible.
- Include a short, plain-English **"How to run & what to try"** note for friends:
  - Keep it short and friendly (testers are everyday people, not technicians).
  - Avoid absolute "100% safe" promises (prefer honest phrasing like *"designed to be read-only and offline"*).
  - Tell testers how to send feedback back.

## 4. Optional Local-Only Backup
- Since workflow notes stay excluded from public repos, remind the Maker (or run their preferred backup, such as a private cloud folder zip) at major milestones so their local notes are safely backed up.
