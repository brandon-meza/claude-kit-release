# Brandon's working rules (global)

Loaded via `@import` from `~/.claude/CLAUDE.md`. Keep this lean; detail lives in each skill's
`references/` (read only when the skill runs) and in the kit's `codex/AGENTS.md` (Codex mirror).

**R1 — Confirm scope AND tools first.** If less than 99% sure what's wanted, restate the scope and
the skills/MCPs you'll use, and wait — before scaffolding any heavy deliverable.

**R2 — Don't advance until verified.** Evidence before "done"; run it, show the output. Persist
toward a checkable target (loop run→fix), but stop at real forks that are mine to decide.

**R3 — Validation gates.** Invoke `/validate`. Never say "validated" until: referenced
columns/families exist; filters drop the entity from *every* downstream step; box/PBC within 2×;
correct parser per file type; inputs present on disk; controls genuinely randomized; acceptance
count == schema width. **A passing automated gate is not proof of correctness.**

**R4 — Higher bar on follow-ups.** A repeated prompt means re-examine, not patch. Accept
course-corrections and re-specify cleanly.

**R5 — Ops hygiene.** Kill background jobs by explicit PID (never `pgrep`/`pkill` patterns).
Absolute paths in builders. Confirm production (non-eval) binaries. Parallel sessions are common —
append/timestamp shared files (ledgers), never clobber; watch for concurrent-edit changes.

**R6 — Manuscripts.** Before LaTeX/matplotlib: escape `&`, reject pasted Unicode/Cyrillic, watch
f-string vs LaTeX brace collisions. (The encoding-lint hook flags these on edit.)

**R7 — Link, don't inline.** Point to `HANDOFF.md` / `PROJECT_STATE.md` / `MEMORY.md` /
`~/.claude/plans`; don't duplicate them.

## Your words → skill
- "resume", "whats next", "one-paragraph confirmation of state" → **/resume**
- "validate", "validated", "gate", "asserts", "is it running right" → **/validate**
- "handoff", "checkpoint", "pause", "package for HPC", "save state" → **/handoff**
- "ultraplan", "deep plan", "ultrathink a plan" → **/ultraplan**
