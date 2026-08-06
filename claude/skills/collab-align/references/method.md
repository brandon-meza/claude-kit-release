# collab-align — method reference

Detail for the gated pipeline in `SKILL.md`. Read the stage you're in; don't front-load the whole
file. Through-line: **a collaborator's document update becomes a feasibility-grounded plan whose
acceptance test is a quantity they measured — piloted before it costs weeks.**

---

## Stage 0 · MAP  (changelog if there's a prior version; first-read map if not)
Branch on whether a previous version exists.

**A prior version exists → CHANGELOG.** Diff the new manuscript **and SI** against the previous
version — the SI is where new controls hide.
- Extract text: `pdftotext file.pdf out.txt` (poppler). Word counts + section/figure headings first to
  scope the diff.
- Sentence-level diff (robust to reflow): de-hyphenate line breaks, collapse whitespace, split into
  sentences, `difflib.SequenceMatcher` opcodes → print `[+ added]`/`[- removed]`/`[~ was/now]`.
  Docx alternative: `pandoc` if installed.
- Report the **science**, not the text churn: new results, **new control experiments**, revised or
  withdrawn claims, changed figure content. Flag population/model reinterpretations explicitly.

**First contact — first manuscript, a conversation log, or a new dataset → BASELINE MAP.** There is
nothing to diff, so read it structured and build the baseline instead of a delta.
- Manuscript/SI: extract with `pdftotext`; map the **key results, central claims, and figures**
  (what each figure proves), and the system/conditions.
- Conversation log / notes / Slack: pull the **explicit asks** and the **experimental observations**
  (the measured quantities, with their conditions) — a log often carries the asks *and* the data.
- New dataset: characterise what it is (files on disk, format, what it measures) so Stage 2 can score
  reuse. Note gaps you'll need from the collaborator.
- Output a one-page baseline map: results / claims / figures / asks / conditions. This is the
  reference Stages 1–7 align against, the same role the changelog plays for an update.

⏸ STOP: hand the collaborator the changelog **or** the baseline map before proposing anything.

---

## Stage 1 · ASKS
- Read every `notes*.md` / pasted thread. **RE-READ right before planning** — these files grow, and
  the operative question is frequently the *appended last line* ("In addition, the unfolding of the
  dimer somehow shifts the equilibrium to P2").
- Separate **explicit asks** ("can MD show the G28–S2 interaction?") from **implicit** ones (a claim
  in the manuscript MD could test).
- Pull the **exact experimental conditions** and pin them as hard constraints: temperature,
  pH/protonation, **oligomeric state**, ionic strength/kosmotrope, construct/truncation. These
  become the ideate constraints and the figure/number conditions in Stage 7.
- List the **blocking questions / missing inputs** (deposited coordinates, buffer/salt, their
  timeline, monomer-vs-assembly intent) and put them to the collaborator at the ⏸ STOP — a guessed
  input wastes the compute it feeds. Ask, don't assume.

---

## Stage 2 · GROUND (introspect on disk)
Before scoring feasibility, read the real environment and **cite files**:
- Reusable analysis/CV code (what already computes their observable's cousin?), force fields on disk,
  the run infra + **measured throughput** (ns/day at a known system size), the build toolchain.
- "Reuse the machinery you have" with no file cited is not feasibility — it's the failure this skill
  kills. Name the module, the FF path, the ns/day.

---

## Stage 3 · IDEATE  → hand to `ideate`
Pass the goal + the pinned conditions + the on-disk citations. The `ideate` **measurable target**
must be **their measured quantity**, restated as a checkable **sign or ratio**:
- Good: "MD per-residue P2−P1 rigidity matches the NMR sign at all 4 diagnostic residues" (mirrors
  their Fig 6); "turn occupancy tethered ≥ 2× free."
- Bad: an absolute ΔΔG(pH) or rate — enhanced-sampling of a weak/transient feature rarely converges
  (the CTD 2-CV OPES ran ESS ~4%); an absolute target is unfalsifiable in practice.
The Feasibility axis is the Stage-2 citations. CONVERGE recommends a top pick + 1–2 orthogonal
co-anchors (a 2-axis plane beats one coordinate).

---

## Stage 4 · PLAN  → hand to `ultraplan` + `nested-plans`
The Stage-3 measurable target **is** each stage's acceptance test; the Feasibility citations seed
ultraplan's introspect-first. File as a **nested subplan** rolled up to the project's main plan, so
the collaborator arc doesn't disturb finished work. Pin the genuine forks (construct size, force
field, hardware) as explicit decisions.

---

## Stage 5 · BUILD + VERIFY
- Build → define the observables as **analysis functions with an indexing gate** (assert the atoms
  you selected really are the right residues — protonation/caps shift serials).
- **Verify the mechanism on a SHORT run before production:** the CV/tether/restraint behaves
  (e.g. a 2 ns test showed the pull held at 2.999 nm vs d0=3.0, 283 K, no hang) and the analysis
  reproduces the biased CV (recomputed-vs-COLVAR gate). Invoke `validate`.
- **Verify agent/automated output yourself** — a passing self-report is not proof (`validate` R3).

---

## Stage 6 · PILOT → SCALE
Never commit GPU-weeks blind. Design a **pilot that answers the crux cheaply**:
- Two-basin / stability-contrast readouts need **no full exchange**: does a pre-formed state HOLD in
  one condition and DISSOLVE in the control? That is answerable in a fraction of the full run.
- State the **go/no-go criterion up front** ("turn holds tethered/floppy and dissolves free → scale;
  else stop and ship the ready result").
- Include a **negative control** — a case that should show *no* effect (a scramble, a
  conservative/surface mutation, or an off-condition). If the "effect" also shows up in the control,
  the contrast is an artifact, not signal. The falsifiable claim is the contrast passing where the
  control does not.
- **Surface the honest cost** (system size → ns/day → wall-clock) and get an explicit go before the
  full campaign. Honor the collaborator's stated timeline priority.

---

## Stage 7 · PACKAGE  → `sci-writing`
- **Two-track:** the ready result (their "put this in the paper") is packaged **now** as a clean
  figure + paragraph + Methods; the new arc is the second-stage deliverable, droppable if slow.
- **Reproduce their exact conditions** in every figure and number (temperature, oligomeric state,
  construct). A structure panel at the wrong oligomeric state, or a peel at the wrong scope, is wrong.
- `sci-writing` for the prose (figure-first opening, controlled vocabulary, intra-scope precision).
  Ground every number against source data; never let an unverified value in.

---

## Ops gotchas (learned the hard way)
- **Never `source` a run wrapper that contains mdrun logic** (e.g. `run_gpu_opes.sh`) just for its
  env — it executes with an empty arg and can `cd` into a finished run. Extract the `export` lines
  or source an exports-only `gmxenv.sh`. Guard `: "${LD_LIBRARY_PATH:=}"` before sourcing under `set -u`.
- **Delegated agents drift:** an agent asked for a headless render may open an interactive GUI and
  re-loop, burning tokens. Give a tight spec + "no GUI, report and STOP"; verify its output yourself;
  kill stray GUIs by explicit PID; a runaway that keeps resuming needs `TaskStop` + killing whatever
  it left running.
- **Parallel sessions:** `git fetch` before committing; append/timestamp shared ledgers.
- Match the compute to the wait: harness-tracked work re-invokes you on completion — don't poll;
  for detached MD, a background `until`-loop or a `Monitor` on the driver log gives the transitions.

---

> _The worked example from the maintainer's own project is omitted from the
> public release; it described work that is not yet published._
