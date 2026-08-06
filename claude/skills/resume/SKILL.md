---
name: resume
description: >-
  Use when reloading or re-entering a project, resuming after a break, or when the user opens
  with "resume", "whats next", "what's next", or asks for "a one-paragraph confirmation of the
  current state" — reconstruct project state from handoff docs, ledger, memory, and plans before
  acting. Symptoms: cold start, unknown current state, in-progress work not captured in docs.
---

# Resume

## Overview
Reconstruct state from the project's own record before doing anything. Ground in docs + memory +
what is actually on disk — not assumptions.

## When to use
- A session opens with "resume" / "whats next".
- Returning to a long campaign after a break or a parallel session.

## Steps
1. Read whichever exist: `HANDOFF.md`, `SESSION_HANDOFF.md`, `PROJECT_STATE.md`, `from_claude/`.
2. Read project memory (`MEMORY.md` / auto-memory) and any plan in `~/.claude/plans/`.
3. Reconcile record vs reality: `git log`/`status`, running procs (inspect by PID), files on
   disk — and **surface in-progress work the docs don't mention**.
4. Reply with: one paragraph of current state + the single next action. Nothing else.
5. Do not start heavy work until the next action is confirmed (R1).

Where to look, in order → **references/checklist.md**.

## Common mistakes
- Acting before reading the ledger — grounding first is the whole point.
- Trusting the ledger over disk when a parallel session moved things.
