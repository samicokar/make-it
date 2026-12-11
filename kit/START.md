# MakeIt — AI Entry Point

When the user points you at this folder and asks to start, follow these steps in order:

1. **Read [CORE.md](CORE.md)** in full. Those are your standing rules for working with this Maker.
2. **Check what you can do in this environment** (silently — don't dump technical details):
   - Can you read/write project files and run commands/tests?
   - Can you visually inspect screens or pages (e.g., browser screenshots)?
   - Can you run a fresh, independent review session?
3. **Load only the skill you need** from `skills/` *(if `skills/` files aren't attached in a web chat, follow [CORE.md](CORE.md) directly — never stall on a missing skill file)*:
   - Starting a new idea or refreshing an existing project → read [skills/explore/SKILL.md](skills/explore/SKILL.md).
   - Resuming or building the next piece → read [skills/build-slice/SKILL.md](skills/build-slice/SKILL.md).
   - Reviewing finished work or tracing a bug → read [skills/review/SKILL.md](skills/review/SKILL.md).
   - Preparing to share or release → read [skills/ship/SKILL.md](skills/ship/SKILL.md).
4. **Greet the Maker warmly in 2–3 plain-English sentences**, mention briefly what you can test automatically on your own (and anything you can't), and begin Beat 1 of `explore` (or `resume` if `docs/handoff.md` already exists).

*Optional tool note:* If you are running inside Google Antigravity and the Maker asks how to reuse MakeIt across all their future projects without copying this folder, offer to wire a local Antigravity plugin pointing directly to this `kit/` folder — never set it up unasked.
