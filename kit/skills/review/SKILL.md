---
name: makeit-review
description: >-
  Run a strictly read-only, 1-round, blockers-only fresh-eyes review on a
  finished slice or trace a bug and sweep for twin bugs / shared root causes.
  Use after completing a slice, when diagnosing a bug, or when the Maker asks
  for a second opinion.
---

# MakeIt Review — 1-Round Blockers-Only & Twin-Bug Sweep

Follow [CORE.md](../../CORE.md). **Strictly read-only:** never edit files or create commits during a review or diagnosis pass.

## Mode A — Slice Review (1 Round Max, No Ping-Pong)

1. **Use fresh eyes:**
   - If your AI app supports a fresh, independent review helper (or a second AI the Maker opted into during Explore), run it with **balanced/medium effort** by default (only suggest high effort before a major release or security-sensitive change).
   - If running in a web-only chat or using a separate AI app, hand the Maker the **Copy-Paste Review Prompt** below.
2. **Hard anti-weeds contract (must be included in every review):**
   - Report **ONLY real blockers (CRITICAL or HIGH)**:
     - **CRITICAL:** crashes, data loss/corruption, privacy/security leaks, broken Anchor guarantees, touching real user data.
     - **HIGH:** wrong numbers/logic, broken user-facing behavior, broken tests or invariants.
   - **FORBIDDEN:** Do NOT report style nits, naming preferences, minor refactors, "could be cleaner", or speculative micro-optimizations.
   - **Evidence required:** Read changed functions in full; never guess. If something can't be proven, label it `UNDETERMINED` and say what's missing.
   - Keep the full review under ~20 lines with a clear `VERDICT: PASS` or `VERDICT: NEEDS_FIX`.
3. **Stop after 1 round:**
   - Verify any reported blocker against real code/tests before acting.
   - Fix confirmed blockers, re-run automated checks, and **stop** — do not loop back for rounds 2, 3, 4 unless the Maker explicitly asks.

### Copy-Paste Review Prompt (For Web Chats or a Second AI)
```text
Act as a strictly read-only, 1-shot reviewer.
Report ONLY CRITICAL (crashes, data loss, privacy/safety leaks) or HIGH (wrong results, broken features) bugs.
Do NOT report style nits, naming preferences, or "could be cleaner" ideas.
If you can't prove an issue from the code shown, say UNDETERMINED instead of guessing.
Keep your reply under 20 lines starting with VERDICT: PASS or VERDICT: NEEDS_FIX.
```

---

## Mode B — Bug Diagnosis & Twin-Bug / Root-Cause Sweep

When diagnosing or finishing a fix for a real bug:

1. **Prove the cause (read-only):** State *why* it broke (not just the symptom) with exact evidence. If git history is available, look past formatting/rename commits to the real introducing change — or say *"I can't prove the origin yet"* instead of guessing.
2. **Sweep for twin bugs (read-only):** Generalize the mistake (strip out local names) and search similar parts of the project for the same flaw. Classify each spot as **CONFIRMED**, **SAFE**, or **UNDETERMINED**.
3. **Elevate to shared root cause when warranted:** If the same mistake appears in **2 or more places**, flag it in plain English and ask the Maker whether to fix the **shared root cause in one place** (so that whole category of bug stops coming back) rather than patching copies one by one.
4. **Wait for approval** before editing other files outside the original fix.
