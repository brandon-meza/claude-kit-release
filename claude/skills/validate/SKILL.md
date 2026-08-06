---
name: validate
description: >-
  Use when about to call anything "validated", "verified", or "done", when running or
  accepting a Codex/automated gate, before committing an analysis or build, or when the
  user says validate, validated, gate, "check it's running right", or "give me asserts" —
  especially results that already passed an automated gate. Symptoms: schema/column
  assumptions, PBC/box sizing, missing trajectories on disk, negative controls, jackknife n,
  "it passed", "Codex said it's validated".
---

# Validate

## Overview
**"Validated" means the result was checked against the live data — not that a step completed.**
A gate that reported "pass" can still be scientifically wrong. Violating the letter of this
checklist is violating the spirit of it.

## When to use
- Before saying *validated / verified / done*, before any commit.
- Accepting a Codex or automated build — **especially one already labeled "validated".**
- The user says: validate, gate, asserts, "is it running correctly".
- Not for: prose-only edits with no data, table, or artifact behind them.

## The gate (quick reference)
| # | Check | Assert |
|---|-------|--------|
| 1 | Columns / families | Every column & family the spec references exists in the **live** table |
| 2 | Filter completeness | An excluded entity is dropped from **every** downstream step (screening **and** site-feature validation) → correct `n` and jackknife |
| 3 | Box / PBC | Box dimensions within 2× of expected; flag anything larger (the ~10× catch) |
| 4 | Parser | Correct parser per file type — never read `README.md` as CSV |
| 5 | Files present | Every expected input (`.xtc`/`.cpt`/table) exists on disk before a full pass |
| 6 | Controls | Negative controls are genuinely randomized, **not** periodic sequence rotation |
| 7 | Acceptance count | Acceptance-check column count == current schema width |

Full procedure + copy-paste checks → **references/checklist.md**.
For independent confirmation (you often run parallel sessions), spawn a subagent to re-check
1/3/5 while the main line continues.

## Red flags — STOP and run the gate
- "It passed the gate" / "Codex said validated"
- "The columns are probably there"
- Reporting SE / `n` / p-values without recomputing them from the data
- Launching a full re-pass without checking the files exist

## Rationalizations
| Excuse | Reality |
|--------|---------|
| "The gate passed" | Gates check completion, not correctness — a "validated" build had a ~10× oversized box |
| "Those columns should exist" | A spec twice referenced absent columns → two gate failures; assert against the live table |
| "The filter is applied" | A filter dropped the protein from screening but not site-features → wrong `n`/jackknife hidden in a passing pipeline |
| "Controls are random" | Periodic sequence rotation is not randomization — verify it |

Report each check **pass/fail with evidence**. Commit only when green.
