---
name: makeit-explore
description: >-
  Run a short, friendly 5-6 beat opening conversation to turn a new idea (or
  an existing project refresh) into a locked Anchor, an evolving Vision, and a
  thin project setup before writing any code. Use when the Maker says "explore",
  "start a new idea", or wants to refresh an existing project.
---

# MakeIt Explore — Shape the Idea Before Building

Follow [CORE.md](../../CORE.md) (plain English, short replies, one question at a time, options instead of blank-page questions). "Not sure yet" is always allowed on every step except the idea itself.

## First: New Idea or Existing Project Refresh?

- **If the folder already has code or docs** (a refresh or rebuild):
  1. Run a **5-minute read-only Slice-0 Survey** first. Inspect what currently works, what looks outdated (checking official vendor docs first if relevant), and any great old ideas worth keeping so nothing gets accidentally lost.
  2. Summarize what you found in plain English (under ~12 lines) and ask whether they want to **refresh in place** or **start fresh while carrying over the best ideas**.
  3. Then run the beats below, skipping anything already clear.
- **If the folder is empty or brand new:** Jump straight to Beat 1.

## The 6 Quick Beats (~10 Minutes Total)

Ask **one beat at a time** and wait for the Maker's reply:

1. **The idea (verbatim):** Ask what they want to make and who it's for. Save their exact words verbatim — never rewrite their voice.
2. **The great moment + core actions:** Ask what moment will make someone smile and think *"that was great"*, and the 1–3 main things someone does with it. Offer 2–3 concrete options to react to.
3. **What it must never become (boundaries):** Offer 3–4 short guardrails (e.g., cluttered, needy/accounts, slow, confusing) and let them pick or add their own.
4. **Safety & real data:** Ask what it must never do to a person's data or trust. If it touches real files, folders, or accounts, ask **where that real data lives** so tests never touch it.
5. **What "version 1 works" looks like:** Paint one short, watchable scene the Maker can actually try themselves (never a vague feeling like "it's fun" — describe what they open, click, and see).
6. **Quick working-style check (1 short message):**
   - Ask if they also have a **second AI app** they'd like to use for a second pair of eyes (optional).
   - Ask if they prefer **balanced / budget-friendly effort (recommended)** or extra thorough. *(Default to balanced if unsure.)*
   - Tell them plainly what **you** can test automatically here (code tests, screen/visual checks, fresh review) and what needs their human eyes.

## Playback & Approval Gate

Play everything back in **the Maker's own words**, split cleanly into:
- **Anchor** (locked guardrails — *"if a future chat tries to break this, reject automatically"*)
- **Vision** (evolving direction — *"free to adjust as we learn"*)

**Flag any lines you suggested** (*"these were my ideas — still yours?"*) and settle on the project's **one name**. Wait for an explicit **"yes / approve"** before writing files.

## After Approval (Bootstrap the Thin Project Files)

1. Write `docs/anchor.md`, `docs/vision.md`, `docs/handoff.md` (with `## Context for Next Session`), `docs/backlog.md`, and `docs/worklog.md`.
2. If working in a local folder with git:
   - Keep MakeIt workflow files local-only via `.git/info/exclude` (never pushed publicly).
   - Commit the approved baseline locally (if the Maker wants git tracking), then lock `docs/anchor.md` read-only (`chmod 444` on macOS/Linux) so future chats can't silently alter it.
3. End with **one concrete next step**: either draft the short `docs/v1-contract.md` (first 2–3 small slices) now, or stop cleanly and type `resume` next time.
