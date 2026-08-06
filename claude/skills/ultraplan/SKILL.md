---
name: ultraplan
description: >-
  Use when the user says "ultraplan", "ultrathink a plan", "ultracode", or asks for a deep or
  comprehensive plan before implementing — exhaustive planning and per-stage acceptance-test
  design before any edits, for open-ended analysis or simulation arcs where a wrong assumption
  is expensive. Symptoms: new multi-stage arc, "plan before you touch anything".
---

# Ultraplan

## Overview
Plan exhaustively before touching code — the front half of a gated arc. A wrong assumption caught
on paper costs nothing; caught after a Codex gate or an HPC run, it costs a cycle.

## When to use
- Big or open-ended arcs; before scaffolding notebooks or pipelines.
- User says: ultraplan, deep plan, ultrathink a plan.
- Not for: a single mechanical edit.

## Steps
1. **Introspect first** — read the real data schema and environment; never plan against assumed
   columns or paths.
2. **Decompose into stages.** For each stage, define its **acceptance test** (ties to `/validate`)
   and its **failure modes** up front.
3. **Wide solution space?** Fan out a judge panel with the Workflow tool: 2–3 independent plans
   (risk-first / MVP-first / coverage-first) → score → synthesize the winner.
4. **Write the plan** to `~/.claude/plans/` (use nested-plans for main + subplans).
5. **Present for approval. Do NOT edit until approved** (R1).

Lightweight vs judge-panel examples → **references/method.md**.
