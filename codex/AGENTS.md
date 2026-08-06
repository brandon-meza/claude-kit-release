# AGENTS.md — Codex working rules (Brandon)

Codex cannot read Claude Code skills (`~/.claude/skills`). This file mirrors the same gates so the
Codex side of the closed loop enforces them. Keep it in sync with the kit's `claude/rules.md`.

## Rules
- **R1** Confirm scope AND tools before scaffolding heavy deliverables; if <99% sure, restate and wait.
- **R2** Evidence before "done"; run it, show output. Persist to a checkable target; stop at real forks.
- **R3** Validation gates — run the checklist below. A passing gate is not proof of correctness.
- **R4** A repeated request means re-examine, not patch; accept course-corrections.
- **R5** Kill by explicit PID (never `pgrep`/`pkill` patterns); absolute paths in builders;
  production (non-eval) binaries; append/timestamp shared files (parallel sessions), never clobber.
- **R6** Before LaTeX/matplotlib: escape `&`, reject pasted Unicode/Cyrillic, watch f-string vs
  LaTeX brace collisions.
- **R7** Link to `HANDOFF.md` / `PROJECT_STATE.md` / `MEMORY.md`; don't inline them.

## Validation checklist (run before reporting anything "validated")
Report each **PASS/FAIL with the printed evidence**; accept only if all green.
1. Every referenced column & family exists in the **live** table.
2. An excluded entity is dropped from **every** downstream step (screening **and** site-features)
   → correct `n` and jackknife.
3. Box/PBC within 2× of expected (flag oversized — the ~10× catch); refuse to proceed if broken.
4. Correct parser per file type; never read `README.md` as CSV.
5. Every expected input file (`.xtc`/`.cpt`/table) present on disk before a full pass.
6. Negative controls genuinely randomized, not periodic sequence rotation.
7. Acceptance-check column count == current schema width.

## Spec → gate loop
When handed a spec: first assert every column/family it names exists (checks 1, 2, 7) **before**
running. If the spec references something absent, fix the spec and report — do not proceed.
