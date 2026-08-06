# HANDOFF.md — append a block like this

```markdown
## Checkpoint <YYYY-MM-DD HH:MM> (session <short-id>)

**State:** <one line — leg/step, branch, what just changed>

**Systems**
| system | status | last step | artifact on disk? |
|--------|--------|-----------|-------------------|
| run_eps_pp088 | running | 42 ns | eps088.cpt ✓ |
| ...           | queued  | —     | — |
| ...           | missing | —     | ✗ (needs repack) |

**Verified on disk:** <list of .cpt/.xtc/tables confirmed present>
**Missing / to repackage:** <list, or "none">

**Reload prompt (paste to resume):**
> Resume <project>. Read <path>/HANDOFF.md and the plan at ~/.claude/plans/<plan>.md,
> then give me a one-paragraph confirmation of current state and the single next action.

**Next action:** <the one concrete next command>
```

Notes
- Timestamp every block; append, never overwrite (parallel sessions).
- Convert relative dates to absolute.
- If a checkpoint's file isn't on disk, mark it missing — do not claim it as resumable.
