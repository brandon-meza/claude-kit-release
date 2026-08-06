# /resume — where to look, in order

1. **Project handoff docs** (first that exists):
   `HANDOFF.md` · `SESSION_HANDOFF.md` · `PROJECT_STATE.md` · `from_claude/docs/PROJECT_STATE.md`
2. **Project instructions:** `CLAUDE.md`, and `AGENTS.md` (the Codex side).
3. **Memory:** repo `MEMORY.md` and auto-memory.
4. **Active plan:** `~/.claude/plans/*.md` (nested-plans = main plan + interim subplans).
5. **Reality check** (this is what surfaces work not in the docs):
   - `git -C <proj> log --oneline -8` and `git -C <proj> status`
   - running jobs: `pgrep -af 'gmx|plumed|python'` — **inspect only**; if you must stop one, kill
     it by explicit PID (R5)
   - newest outputs: `ls -t <proj>/**/*.xtc 2>/dev/null | head`

Reply format:
> **State:** <one paragraph>. **Next:** <one concrete action>.

Then wait for confirmation before any heavy work (R1).
