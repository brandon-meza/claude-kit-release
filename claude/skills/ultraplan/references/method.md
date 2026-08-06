# /ultraplan — two grades

## Lightweight (default) — plan mode + deep reasoning
> ultrathink — before writing anything, produce a full plan for <target>: schema to introspect,
> columns/families to assert, the acceptance test per stage, and the failure modes. Don't edit
> until I approve.

## Heavy — judge panel via the Workflow tool (wide / uncertain arcs)
> Use a workflow: draft three independent plans for <target> (risk-first / MVP-first /
> coverage-first), score them with parallel judges, and hand me the synthesized winner.

## Always
- Introspect the real data/schema **before** planning.
- Every stage gets an acceptance test (→ `/validate`) and named failure modes.
- Persist the plan to `~/.claude/plans/` (nested-plans: main plan + interim subplans).
- No edits until the plan is approved (R1).
