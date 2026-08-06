# CONTEXT — why this kit exists (self-contained reload doc)

This folder was built from a deep analysis of Brandon's Claude Code usage. It is intentionally
kept apart from the maintainer's research projects so that work stays scoped. If you are a fresh
session here, this file is all the context you need.

## The analysis in one paragraph
Across 35 analyzed sessions (2026-06-25 → 07-19), the work is long-horizon computational chemistry:
MD/LLPS simulation, cross-force-field descriptor analysis, and manuscript prep. Outcomes are strong
(0 failed, 11 fully / 20 mostly / 4 partial; 1 unhelpful in 35). Friction is **bimodal and never
scientific** — 21 of 28 events are buggy_code: analysis threads fail on **schema/data-presence
mismatches**, sim/ops threads on **path/process/build plumbing**, manuscripts on **LaTeX/encoding
hazards**. Every recorded bug was in the scaffolding around correct results.

## What was built (the ≥90%-keep-using filter)
Global, because the whole corpus is this kind of work:
- **/validate** — encodes the real recurring bugs as gates (absent columns/families, incomplete
  filters → wrong n/jackknife, ~10× PBC boxes, README-as-CSV, missing trajectories, fake controls,
  stale acceptance counts).
- **/handoff**, **/resume** — formalize the ledger/reload ritual already used everywhere
  (HANDOFF.md, PROJECT_STATE.md, "resume", "whats next").
- **/ultraplan** — plan + per-stage acceptance tests before edits (word already in use).
- **rules.md** R1–R7 (imported into ~/.claude/CLAUDE.md) + **hooks** encoding-lint & merge-guard
  + **codex/AGENTS.md** mirror.

## Decisions (all confirmed with the user)
- Kit is a git repo, symlinked into `~/.claude` (source of truth, versioned, pushable).
- The separate research project is left untouched; this meta-work lives only here.
- Codex gets an `AGENTS.md` mirror because it cannot read `~/.claude` skills.
- `/goal` folded into rule R2 + built-in `/loop` (thin language evidence for a standalone skill).
- `env-capture` (GROMACS/PLUMED/OPES freeze) left project-local to the CTD/alia project, not global.

## Trigger vocabulary (mined from 1,375 user messages)
resume 41 · validate/validated 100 · gate 129 · check 164 · verify 64 · handoff 53 · spec 115 ·
codex 96 · "ultraplan"/"ultracode"/"ultrathink" appear verbatim. Skills are wired to these words.

## Roadmap (specs scaffolded in `docs/specs/`; NOT built — execute in a fresh kit session)
1. **Self-validating campaign orchestrator** — gate physical sanity before "complete", skip-missing
   gracefully, resume ledger. → `docs/specs/2026-07-19-campaign-orchestrator-design.md`
2. **Parallel publication pipeline** — figures / change-tracked PDF / encoding-lint as concurrent
   agents, each committing green. → `docs/specs/2026-07-19-publication-pipeline-design.md`
3. **Test-driven analysis loop** — introspect schema → acceptance tests → iterate to green.
   → `docs/specs/2026-07-19-tdd-analysis-loop-design.md`

## Provenance
The per-thread session-insights report this kit was derived from is kept private.
