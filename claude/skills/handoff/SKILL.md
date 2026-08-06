---
name: handoff
description: >-
  Use when pausing work, checkpointing, packaging runs for HPC, saving state before a break,
  or handing a project off to another session, a collaborator, or a student — when the user
  says handoff, checkpoint, pause, "save state", "package for HPC", or "safe point". Also when
  a long MD/analysis campaign needs a durable resumable record before stopping.
---

# Handoff

## Overview
Leave the project in a state any session (including a parallel one) can resume from without you.
Write to the project's **existing** handoff file if it has one.

## When to use
- Pausing / stopping a long run or analysis; end of a work block.
- Packaging jobs for HPC; before a context compaction.
- User says: handoff, checkpoint, pause, save state, safe point.

## Steps
1. **Find the ledger.** Prefer an existing `HANDOFF.md` / `SESSION_HANDOFF.md` / `PROJECT_STATE.md`
   in the project. If none, create `HANDOFF.md`.
2. **Snapshot state** — current leg/step/wall-clock, branch, and what just changed.
3. **Classify every system/run** as completed / running / queued / missing.
4. **Verify referenced artifacts exist** — every `.cpt`, `.xtc`, table, or figure the ledger
   names is actually on disk (reuse `/validate` check 5).
5. **Write a durable reload prompt** — the exact next command and what to check first, so
   `/resume` (or a fresh session) can pick up cold.
6. **Parallel-safe write** — append a timestamped block; do **not** overwrite a sibling session's
   entries. Kill background jobs by explicit **PID**, never `pgrep`/`pkill` patterns.

Template → **references/template.md**.

## Common mistakes
- Overwriting a ledger another live session is also editing (you multi-Claude 34% of the time).
- Recording a checkpoint whose `.cpt` file isn't actually present.
- A reload prompt that assumes context the next session won't have.
