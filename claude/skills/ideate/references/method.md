# ideate — method reference

Detail for the five-stage gated pipeline in `SKILL.md`. Read the stage you're in; don't front-load
the whole file. The through-line: **a strong model already diverges well — this method forces it to
decompose, ground feasibility on disk, and score fit against a restated measurable goal.**

---

## Stage 0 · INTAKE
Restate three things and confirm before anything else:
- **Goal** in one line.
- **Claimed novel angle** — what the user believes is new. Novelty scoring in Stage 4 is *relative to
  this*; without it you can't tell a real contribution from a textbook transplant.
- **Hard constraints** — tooling, compute/time budget, data already on disk, "must be dimensionless",
  etc. These become Stage-2 constraints and Stage-4 feasibility anchors.

⏸ STOP. Do not frame until the user confirms/sharpens.

---

## Stage 1 · FRAME  (deep-dive spirit, lightweight)
Position the goal against prior work **from context + quick reasoning** — this is framing, not a
census. Produce:
- A short table: each competing **thread / known approach** tagged `crowded` (well-trodden — a new
  idea here has a high novelty bar) or `open-for-you` (white space relative to the user's angle).
- A 2–3-sentence **white-space read**: plainly where the angle looks novel vs. where it's crowded.

**In `--robust` mode:** keep the same tags but flip their *valence* — a `crowded` (well-validated,
field-standard) thread is now the *preferred* place to land, and `open-for-you`/novel is a *risk* to
justify, not a prize. The white-space read becomes a "where is the proven method, and does it fit my
geometry/data" read.

**Escalation contract:** if real coverage is needed (foundational papers, citation weight, "has anyone
tried X"), *offer* the full `/deep-dive` command — but run it **only if the user asks**. `/deep-dive` is
heavy and checkpoint-gated; don't trigger it silently. Its framing table feeds straight back here.

⏸ STOP. The `crowded` tags become the Stage-2 **avoid list**.

---

## Stage 2 · DECOMPOSE  (sequential-thinking MCP)
Use `mcp__sequential-thinking__sequentialthinking` to build an **auditable spine** — not prose. Force
these fields out explicitly:
1. **Sub-problems** the goal breaks into.
2. **Movable degrees of freedom** — the axes you can actually change (e.g. *which observable* × *which
   time-structure of it* × *which invariant reduction*). These are the generative axes for Stage 3.
3. **Hard constraints** (from Intake) + the **avoid list** (crowded threads from Frame).
4. **"Works" = ONE measurable target.** Restate the goal as a number you could check: e.g. "LOO-CV
   ≥ 0.90 separating P from A on the kept cohort (n=27)", or "onset-time estimator with < X ns scatter
   vs. the reference crossing". This single line becomes the Stage-4 **Fit** column. If you cannot state
   it, the goal is still too vague — go back to Intake.

⏸ STOP.

---

## Stage 3 · DIVERGE  (superpowers:brainstorming)
Generate **≥6** candidate approaches, one-line mechanism each. Do not score yet. Divergence must be
*systematic*, not a free-associate — use the DOF as axes and apply forcing techniques so you get past
the first obvious two:

| Technique | Move |
|---|---|
| **DOF sweep** | Walk each Stage-2 degree of freedom and instantiate a candidate at its extremes/alternatives. |
| **Inversion** | Negate the usual framing ("measure whether it *fails* to relax" instead of "how fast it relaxes"). |
| **Analogy transfer** | Import an order parameter/method from an adjacent field — **and label it as a transplant** (matters for Novelty scoring). |
| **Constraint removal** | Drop one hard constraint, generate, then re-impose it and keep what survives. |
| **Orthogonal wildcard** | ≥1 candidate deliberately outside the obvious cluster. |

**In `--robust` mode:** include the standard/proven/field-standard methods as **first-class** candidates
and drop the forced wildcard — you are enumerating the established options, not escaping them. Still
sweep the DOF so coverage stays systematic; analogy-transfers are welcome, not penalized.

⏸ STOP.

---

## Stage 4 · CONVERGE  (the rubric)
Score every Stage-3 candidate on three axes, **1–5, each with a one-clause evidence note**. The whole
point is that each score is *defended*, not asserted.

- **Third axis — set by mode:**
  - **default → Novelty** (relative to the Intake angle + Frame tags): 5 = new to the field / this
    problem; 3 = known-elsewhere transplant, new *here*; 1 = already standard for this problem. A
    candidate labeled a "transplant" in Stage 3 caps around 3 unless the *adaptation* is the
    contribution — say which.
  - **`--robust` → Evidence/Robustness** (inverse polarity): 5 = field-standard, validated, reproduced,
    backed by prior studies **and/or** your framed data — **cite the study or the on-disk data**, same
    discipline as Feasibility (no citation, no score); 3 = plausible from partial/indirect evidence; 1 =
    speculative/unproven. A proven, unoriginal method is the *target* here — never demerit it for being
    standard.
- **Feasibility** — **introspected, not guessed.** Before scoring, **read the actual environment**: the
  project's feature/analysis modules, `results/`, topology/trajectory facts. Evidence note must cite what
  exists (`features/extract_collective_observables.py already emits contact graphs` → 5) or what's missing
  (`no per-chain COM track exported; needs new extractor` → 2). "Reuse existing machinery" with no file
  cited is **not** a feasibility score — it's the baseline failure this skill exists to kill.
- **Fit-to-target** — does it move the **Stage-2 measurable target**? 5 = plausibly clears it as a single
  monotonic coordinate; low = only marginal/collinear with what already stalled.

Present a **ranked table**: `Candidate · Mechanism · [Novelty|Evidence](+ev) · Feasibility(+ev) · Fit(+ev) · Rank`.
Rank Fit → Feasibility → third-axis — Novelty as tie-break in default mode, **Evidence in `--robust`
(a proven method ranks *above* a novel one on that axis)**. State the rule you used. Recommend a **top pick** and 1–2 near-orthogonal runners-up (a 2-axis plane often beats a
single coordinate). Offer the hand-off.

⏸ STOP.

---

## Hand-off to `ultraplan`
On the user's go, the top candidate → `ultraplan`. The Stage-4 **Feasibility evidence** is the seed for
ultraplan's "introspect first" step (files that exist vs. need building); the Stage-2 **measurable
target** becomes ultraplan's stage acceptance test. Nothing is re-derived — CONVERGE stops exactly where
ultraplan starts.

**Never** launch production MD / heavy compute to *test* a candidate without an explicit user go — that
is a real fork (cost, wall-clock), not an autonomous step.

---

> _The worked example from the maintainer's own project is omitted from the
> public release; it described work that is not yet published._
