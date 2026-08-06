---
name: collab-align
description: >-
  Use when an experimental collaborator hands you a manuscript / SI / notes / conversation log and
  you need to align your own simulations to it — whether it is the **first draft** or an **update**
  (`*_v2*`), `notes*.md` or a pasted Slack thread with "can MD show X" asks, "they sent the
  paper/revision", "what can my simulations add to their work", or packaging an existing result for
  their manuscript. Symptoms: a collaborator draft you have not mapped or diffed, asks buried in chat
  notes (often the appended last line), unsure which simulation is worth the compute, a ready result
  to write up for their paper.
---

# collab-align

## Overview
Turn a collaborator's document update into a **ranked, feasible simulation plan plus paper-ready
deliverables**. The value is the discipline a naive pass skips: **diff what actually changed**,
extract their **explicit and implicit asks with the exact conditions**, and ground every proposed
run in **what your toolchain can deliver and what they can measure** — then pilot before you spend
the compute. Runs as **gated stages, one per turn, ⏸ STOP after each**, so the collaborator (and you)
steer.

## When to use
- A collaborator sends a new manuscript/SI version, or notes/Slack with "can MD show…", "put this
  in the paper", "we added controls".
- You have a finished simulation result and need to package it for their paper.
- **Not for:** your own solo project (→ `ideate`/`ultraplan` directly); a pure lit search (→ `/deep-dive`);
  polishing prose you already have (→ `sci-writing` directly).

## The pipeline — one stage per turn, ⏸ STOP after each
| Stage | Do | Engine |
|---|---|---|
| **0 · MAP** | **If a prior version exists:** diff new vs old manuscript **and SI** (pdftotext + difflib) → a *scientific* **changelog** (new results, new controls, revised/withdrawn claims). **If it is the first manuscript / a conversation log / a new dataset:** a structured **read** → a *baseline map* (their results, claims, figures, and the asks/conditions in it). Hand over the changelog or map. | direct (see references) |
| **1 · ASKS** | Read `notes*.md` / the pasted thread for **explicit** sim requests. **RE-READ before planning — notes grow, and the crux is often the appended last line.** Extract the exact **conditions** (T, pH/protonation, oligomeric state, concentration, construct). List the **blocking questions / missing inputs** (deposited coordinates, buffer, their timeline) and put them to the collaborator — don't guess them. | direct |
| **2 · GROUND** | Introspect on-disk capability: reusable analysis code, force fields, hardware + measured throughput, run infra. What exists vs must be built — **cite the file**. | direct (read the repo) |
| **3 · IDEATE** | Frame → decompose → diverge → converge to a ranked shortlist. The **measurable target must map to THEIR observable** (their figure / relaxation / shift), and be a **sign or ratio you can converge**, not an absolute you can't. | **→ `ideate`** |
| **4 · PLAN** | Staged methodology; **each stage's acceptance test = the measurable target**. File as a nested subplan under the project's main plan. | **→ `ultraplan` + `nested-plans`** |
| **5 · BUILD + VERIFY** | Build the system → define the observables → **verify the mechanism (CV / tether / gate) on a short run BEFORE production**. Verify any agent/automated output yourself. | `hpc-run`/local; **`validate`** |
| **6 · PILOT → SCALE** | Run a **cheap pilot that answers the crux** (a stability or sign contrast needs no full convergence). The contrast must also clear a **negative control** — a case that should show *no* effect (a scramble / conservative mutation / off-condition) — so a spurious difference doesn't pass. Only then commit the expensive campaign, and **surface cost + get an explicit go/no-go** before GPU-weeks. | direct |
| **7 · PACKAGE** | Two-track: package the **ready** result for their paper **now**; polish the prose; **reproduce their exact conditions** in every figure and number. | **→ `sci-writing`** |

## The connective method — why this is a skill, not eight tool calls
- **MAP → ASKS:** the changelog (or first-read map) tells you *which* result/control each ask refers to.
- **ASKS → GROUND:** their observable × your on-disk machinery **bound** feasibility — that becomes the `ideate` Feasibility axis (grounded on files, not guessed).
- **GROUND → IDEATE:** the measurable target **is** their measured quantity you can reproduce; state it as a sign/ratio (the CTD OPES ran ESS ~4% — absolutes don't converge).
- **Two-track, always:** package the ready result **now** (their "add this to the paper") *and* open the new arc (their #1 question). **Their timeline guidance governs** ("if the new MD is slow, ship only the ready result").
- **Pilot before GPU-weeks:** an expensive campaign earns a cheap de-risking pilot with a stated go/no-go criterion — never commit weeks blind.
- **Match their conditions:** temperature, protonation/pH, **oligomeric state (monomer vs dimer)**, concentration, construct. A figure at your default condition is *wrong*; verify against their SI.

## Red flags — STOP
- Proposing simulations before **mapping/diffing the document and re-reading the notes** (the crux is often the appended last line).
- A "measurable target" that is an absolute ΔG/rate you can't converge instead of a sign/ratio mapped to their figure.
- Committing GPU-weeks with **no pilot** and **no user go/no-go**.
- A contrast (mutant-vs-WT, condition-vs-condition) with **no negative control** — a spurious difference reads as signal.
- Burning compute on a **guessed input** (coordinates, buffer, oligomeric state) you could have asked the collaborator for.
- A figure or number at **your** default condition (T, oligomeric state) rather than **theirs**.
- Letting an **unverified** number (yours or an agent's) into their manuscript.
- Coloring/claiming **beyond what the analysis covers** (e.g. per-protomer peel drawn as a whole-dimer claim).

Full per-stage detail · the changelog recipe · ideate→ultraplan hand-off · pilot criterion · the
condition-matching checklist · ops gotchas → **references/method.md**.
