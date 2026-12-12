---
name: makeit-build-slice
description: >-
  Run the day-to-day MakeIt build loop: resume and verify project state, align
  on one small slice, propose a plain-English plan, build with automated tests
  and visual checks, run a 1-round review, hand off for Maker eyes-only check,
  and checkpoint cleanly. Use when the Maker says "resume", "next slice",
  "checkpoint", or asks to build a feature.
---

# MakeIt Build Slice — Day-to-Day Loop

Follow [CORE.md](../../CORE.md) at every step.

## 1. Resume & Verify (Never Trust Stale Notes)
- Read `docs/anchor.md` and `docs/handoff.md` (including `## Context for Next Session`).
- **Verify against reality** (check actual files, recent saves/commits, and current state) before trusting the handoff note. If anything disagrees, report the mismatch plainly and stop for direction.
- Output **where things stand** in 2–3 lines and recommend **one clear next step**.

## 2. Align & Propose (Before Writing Code)
- **Pick ceremony tier:**
  - *Light* (tiny, reversible tweak): 2-line confirmation → do it → test → save.
  - *Full* (new feature slice, data/safety change, stack change): align on goal, out-of-scope bounds, and how the Maker will test it with their own eyes.
- **Check the Anchor & risky bets:** Confirm nothing conflicts with `docs/anchor.md`. If the slice depends on an unproven technical assumption, run a tiny throwaway proof first before planning the full slice.
- **Engine → UI rhythm:** Avoid stacking 3+ invisible behind-the-scenes slices in a row — surface progress in something the Maker can see or try.
- Wait for the Maker's **"yes / go"** before coding.

## 3. Build & Prove Automatically (AI Does the Heavy Lifting)
- Build only the approved slice, together with automated tests against **safe sample data** (never real user files/accounts).
- Run all linters, builds, and automated tests yourself — **never ask the Maker to run automated test suites for you**.
- **Visual / UI slices:** If you have browser or screenshot tools, inspect the real rendered UI across key layouts (e.g., wide/narrow, light/dark, empty states) using safe sample data before showing the Maker.
- **If stuck:** After ~2 failed attempts at the same approach, stop and ask in plain English — never silently work around a problem or weaken a safety rule.

## 4. One-Round Review Gate
- For any Full-path slice, run [../review/SKILL.md](../review/SKILL.md) (**1 round only, real blockers only**).
- Fix any confirmed blocker, re-run tests, and stop — no multi-round ping-pong.

## 5. Maker Eyes-Only Check
Use this short 3-part handoff (no filenames, paths, or internal code names unless the Maker asks):
- **What you'll see:** 2–3 plain-English bullets describing the visible change.
- **Checks passed:** 1 short line (e.g., *"All automated tests, visual check, and fresh review passed."*).
- **How to try it:** 1–2 simple steps for the Maker's own eyes. If steps depend on an earlier step's result, give **Step 1 only** and wait.

Never mark a visible feature **sealed/done** until the Maker tries it and confirms it works.

## 6. Checkpoint (`checkpoint`)
When the Maker confirms the slice works (or before ending a long chat):
1. Update `docs/handoff.md` (keep it short, and refresh `## Context for Next Session` with any new environment quirks, Maker preferences, or non-code gotchas).
2. Append one brief line to `docs/worklog.md`, update `docs/state.json` if a backend contract was sealed, and park any deferred ideas in `docs/backlog.md` with a reopen trigger.
3. Clarify **local save vs. online push** (never push online without explicit approval), save/commit locally (**no version bump or release tag needed for everyday slices**) — or, if the Maker prefers zero-token manual saves, hand them a 3–6 word commit label to run via their save script/button — and report in 3–5 plain lines.
4. Remind the Maker to start a fresh chat (or compact) after a finished slice or messy debugging session so old logs and screenshots don't slow down future turns.
