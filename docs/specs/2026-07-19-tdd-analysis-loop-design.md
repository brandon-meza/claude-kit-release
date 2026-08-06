# Roadmap spec — Test-driven analysis loop

**Status:** scaffold (not built). Execute in a fresh session in the kit.

## Goal
Make descriptor/analysis notebooks self-correcting: introspect the real schema, emit acceptance
tests first, then write the notebook and iterate run→fix until green. Automates the nb14 fix so
specs that reference nonexistent columns fail on paper, not in a Codex gate.

## Architecture
`/ultraplan` (introspect + design tests) → generate test suite → write notebook → bounded run→fix
loop (the persistence half of R2 / `/goal`) → final `/validate` gate → commit.
- **Introspect.** Read the live table; emit columns, family values, dtypes, per-family `n`.
- **Generate acceptance tests** (pytest-style asserts, = the `/validate` checks):
  column existence; correct `n` per family; jackknife drops exactly one; negative controls
  genuinely randomized (not periodic rotation); acceptance count == schema width; filter drops the
  entity from every downstream step.
- **Write + loop.** Execute the notebook (papermill/nbconvert), capture failures, fix (spec or
  code), re-run — bounded iterations — until all tests pass.
- **Final gate.** `/validate`, then commit.

## Tools
`/ultraplan` · `/validate` · pytest (or inline asserts) · papermill/nbconvert · git.

## Inputs (parameterized)
A data table + an analysis goal/spec.

## Out of scope
Scientific interpretation of results.

## Acceptance
Given the crossff table and a spec referencing a nonexistent column (e.g. `tau_contact_over_res`):
tests fail first (RED), the spec/notebook is corrected, and the loop converges to green — the nb14
failure, caught and fixed automatically.
