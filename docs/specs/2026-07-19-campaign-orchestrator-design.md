# Roadmap spec — Self-validating MD campaign orchestrator

**Status:** scaffold (not built). Execute in a fresh session in the kit.

## Goal
Run an MD campaign that **never marks a run "complete" until physical-sanity gates pass**, skips
missing inputs gracefully instead of crashing, and keeps a resume-able ledger. Turns after-the-fact
bug catches (oversized boxes, missing trajectories) into pre-flight blockers.

## Architecture
A driver (Workflow pipeline over a system manifest, or a `/campaign` skill) with three stages per
system, reusing existing pieces:
- **Pre-flight gate** (before launch) — `/validate` checks 1/3/4/5: inputs present, box/PBC within
  2×, topology matches, correct parsers.
- **Launch + monitor** — submit to HPC or local `gmx mdrun`; poll with `/loop`+Monitor; kill by PID.
- **Post-run gate** (before "complete") — convergence, recrossing/diffusivity (OPES/FES), trajectory
  present and finite (no NaN/blowup).
- **Ledger** — `/handoff` format: completed / running / queued / missing + resume prompt (append,
  timestamped, parallel-safe).

## Failure policy
- Oversized box / broken PBC → refuse, flag, do not launch.
- Missing trajectory/input → skip-with-log, never crash the pass.
- Optional independent-verify subagent re-checks box/PBC/files.

## Tools
Workflow (pipeline over systems) · `/validate` · `/handoff` · `/loop`+Monitor · git.

## Out of scope
Force-field parameterization; the orchestrator drives existing pipelines only.

## Acceptance
On a seeded set containing one ~10× box and one missing trajectory: flags the box (0 launched for
it), skips the missing with a logged warning, completes the rest, writes a resume ledger — **zero
crashes, zero false "complete".**
