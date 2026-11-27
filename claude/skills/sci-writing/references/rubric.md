# Rubric — figure-guided, one-peak scientific writing

The house rubric, distilled from PI feedback on a computational-MD revision round (2026-07), the
comparator computational-MD papers we studied, and every revision pass since. Read this when a
polish needs more than the SKILL.md checklist — restructuring a Results section, deciding
main-vs-SI, or reframing an abstract/intro/conclusion.

Numbers labelled "measured over 36 papers" come from a 2026-08-03 corpus pass over a local
library of accepted papers (18 generalist/materials + 18 comp-chem/ACS). **A house override is a rule we keep even though the corpus does otherwise** — each
one is labelled as such below. Do not soften an override toward the corpus average.

- Two difficulties (one peak; figure-guided language) · Controlled vocabulary — the discipline
- **Claim verbs — the measured ladder** · **Sentence architecture — position, not length**
- Three-tier data policy · Journal-structure lessons · Reframing abstract/intro/conclusions
- **Section shapes** (abstract slot map, Methods checklist, limitations, captions)
- **Venue register** (tense/voice) · Exemplar-tone calibration · Gated multi-agent review

## Two difficulties every draft is checked against

**Difficulty 1 — Is there one identifiable peak?**
A high-impact paper has a single headline result and every figure builds toward it. If a draft
"has many results but no climax", it fails D1. Fix: name the one peak in a sentence, order the
figures so the reader arrives at it (e.g. Fig 1 validation → Fig 2 setup/mechanism → **Fig 3 the
peak** → Fig 4 consequence), and move everything that does not serve the peak to the SI. The
abstract, intro, and conclusions all lead with the peak; downstream effects are framed as its
consequence, not co-equal findings.

**Difficulty 2 — Is the language figure-guided and reviewer-proof?**
Metaphor-heavy prose invites reviewers to demand extra calculations to justify coined terms.
Fix: figure-guided Wiley style — each Results paragraph states its claim and cites the figure in a
trailing parenthetical "(Figure~X)", then interprets ("These results show…"). Present tense for interpretation, past tense for Methods. One idea per sentence
(≤ ~35 words). A **controlled vocabulary**: choose 2–4 interpretive terms, define each once, and
never introduce a synonym or metaphor for them again. Keep method names (e.g. "dynamic
cross-correlation") only where the method is named in Methods.

**The figure-first opener was a HOUSE OVERRIDE and was RETIRED as the default (2026-09-28).** A
co-author objected to it in review, and the corpus counts below already contradicted it. Default:
claim first, figure in a trailing parenthetical. Across 36 accepted papers only 3.0% (generalist) /
15.4% (comp-chem) of figure references sit in subject position, and 0.4% / 16.0% of figure-bearing
paragraphs open with one; the venue default is a trailing "(Fig.~2a)" — 81.7%, ratio 1 : 5.1 : 2.6
against "as shown in". Both Malay exemplars run 36/0 and 23/2 parenthetical-vs-subject. A
figure-first opener survives only on a genuine observation beat (a sentence that introduces a
construction rather than states a finding), and then: (i) do not describe it as what these journals
do; (ii) never use it on a mechanism/interpretation beat, where it inverts the author's
observation→interpretation order; (iii) **check the named panel contains the cited analysis** — the
opener makes an unsupported claim *look* rigorous (lessons-log 2026-08-01).

Style exemplars the PI pointed to: `advs.201903419`, `adfm.202418863`. Length/structure
comparators (computational MD in Advanced Science): `advs.202411445`, `advs.202521090`.

## Controlled vocabulary — the discipline

- Pick the smallest set of interpretive nouns the paper needs. In one computational-MD manuscript that set was exactly
  **{coupling/correlation, collectivity, trapping}**.
- Define each term **once**, at first use, operationally (tie it to the measured quantity).
- After that, reuse the *same* word every time. A new synonym reads as a new concept and draws
  reviewer questions.
- Sign/direction is stated plainly: positive = in-phase coupling, negative = out-of-phase
  (anti-)coupling. No narrative metaphor for the sign.
- If you cannot say it without a metaphor, state the measured quantity instead (e.g. describe the
  MOF by its measured f_z ≈ 0.5 rather than calling it a "scaffold").
- **The rule covers MEASUREMENT names, not only interpretive nouns.** A stress test found three sets
  a literal reading misses: `surface tension` / `interfacial tension`; `condensed phase` /
  `condensate` / `droplet`; `cut-off distance` / `cut-off values` / `cut-off scheme`. Pick the
  survivor by the document's own majority count — the same logic as the exemplar zero row.
- **Fix the part of speech, not just the word.** A term used as both noun and verb always drifts
  (`readout` survives as a NOUN only, 2026-07-30 (ii)). Record `term | operational sense | part of
  speech`; the part of speech is where the drift hides.
- **A term is banned for ONE idea, not as a string.** List its senses before sweeping — `knob` as a
  design parameter vs `knob` as a layout parameter lived in one file (2026-07-31 (iii)). Never
  bulk-replace across a generator script: a blind pass rewrote the identifier `knob_method` into a
  syntax error in four places (2026-07-31 (ii)). Restrict the sweep to string literals.
- **Sweep four surfaces before returning (R3):** main text, SI, the figure-generating code's **string
  literals only**, and `pdftotext` of the **rendered** figure. Acceptance: zero hits, or a written
  exception (field-standard compounds, e.g. "structure–property relationships").
- **Check the spelling variant at DOCUMENT scope.** One test paper mixed `behaviour` 30 / `behavior`
  10, `analyse` 14 / `analyze` 1, `parametris-` 1 / `parametriz-` 20. A paragraph pass never sees it.
- **Never unify terminology you do not own.** The sweep applies to *our draft*. In a quotation, a
  cited result, a reviewer's words, or published prose, the author's term stands — renaming it
  misreports them. In a blind trial (2026-08-05) the two arms carrying this rule both renamed a
  published quantity, `partitioning free energies` → `transfer free energies`, inside a paragraph
  taken verbatim from an accepted paper; the two arms without it did not. Establish scope before
  sweeping: whose sentence is this?

## Claim verbs — the measured ladder

`lexicon.md` says what to cut; this says what to write. Measured over 36 accepted papers /
~192,000 narrative words, two independent pipelines agreeing within 5%.

| Reach for | Corpus rate (both passes) | When |
|---|---|---|
| **show** | 3.25 / 3.11 per 1k; **36/36 papers**; rank-1 in 12/18 in *both* corpora | the default. Use it unless you can say why not |
| find, observe | 1.0–1.5 per 1k; 36/36 papers | neutral report of what the run produced |
| indicate, is consistent with | 0.3–0.9 per 1k | an inference a reader could contest |
| suggest, may, could, likely | 0.16–1.13 per 1k; 14–17/18 papers per pass | genuine uncertainty. **Not intensifiers — do not sweep them** |
| demonstrate, reveal | 0.34–0.97 per 1k | a handful per paper, on load-bearing claims only |
| establish, confirm | 0.15–0.40 per 1k | marginal. `confirms` implies an independent prior test — name what agrees with what |
| **prove** | 11 hits in ~192,000 words | **banned by usage, not by taste** |
| **cannot exclude / cannot rule out** | **0 hits in 36/36 papers** | not in this register. Do not introduce it |

- **A number outranks any verb.** If you have the value, report it and drop the claim verb:
  "coupling increases" → "\|DCC\| rises from 0.31 to 0.65".
- **Never upgrade a tier during a polish** — and remember a *deletion* can upgrade one (negation
  guard, `lexicon.md`). A strengthened claim is AUTHOR-DECISION, never SAFE.
- **The "none" tier — the same measurement twice.** Before any causal or corroborative verb, write
  down the definition of both variables and check they are not one quantity re-expressed. Uptake at
  1 bar is not "mutually confirmed" by q_st from the same GCMC run; PCA on the same columns does not
  "independently confirm" (lessons-log 2026-07-30 (iv), 2026-08-01 (i)). Route it to
  AUTHOR-DECISION — do not quietly soften the verb and move on.
- **Calibrate the strongest causal word in the passage, not the one you are editing** — including
  the abstract's last sentence and any "provides a design rule for". 44.5% of articles recommend
  actions implying stronger causality than their own results sentence (Haber et al., Am. J.
  Epidemiol. 191:2084, 2022). **Scope this to claims about THIS paper's own results.** Cited
  textbook physics ("the shape is governed by surface tension") is not a claim being calibrated.
- **Hedges are not intensifiers — do not sweep them.** `suggest`, `may`, `could`, `likely`,
  `is consistent with` appear in 14–17 of 18 papers in both corpora and carry claim strength; a
  non-native draft **under**-hedges. If a paragraph states an inference with no hedge left in it,
  the pass cut too much: put one back and say so in the calibration line. This is the one rule here
  that tells you *not* to cut.

## Sentence architecture — position, not length

≤35 words bounds length and says nothing about *where* the interruption sits, which is the real
defect. Across 36 accepted papers the median sentence is 22–24 words, p90 is 39–40, and 15–19% of
sentences exceed 35 — **no paper in either corpus is at 0%.** Treat ≤35 as a **detector**, not a
cap: flag the long ones and fix them by relocation.

- **Stress position — read only the last five words of each sentence.** If that is not what you want
  remembered, rewrite so the finding sits before the full stop. The peak belongs in the stress
  position of the abstract's last sentence and of the Results paragraph carrying it. This fired in
  every paragraph of the stress test; it is the highest-yield rule on this page.
- **Old to new.** Begin each sentence with something already in the previous one. New information in
  a stress position that connects to nothing downstream marks a **missing logical step** — a
  reviewer-question detector, not a style nit. (Test case: a bare "However, more CH4 is adsorbed…"
  became "Above 20 bar the order reverses:", which repaired a real gap between two pressure ranges.)
- **Subject–verb gap ≤ ~6 words.** Readers discount what lands between subject and verb — exactly
  where MD prose parks its conditions: "The DCC matrix, computed over the last 200 ns of each of
  three replicas after discarding 50 ns of equilibration, shows…". Move the qualifier to the front
  or to its own sentence.
- **No sentence opens on a bare `this` / `it` / `these`.** Name the referent: "This is because…" →
  "At high pressure the pore channels approach saturation, and…".
- **Unpack noun clusters of three or more.** "polymer model terminations" is genuinely ambiguous
  (terminations of the model, or a model of terminations?) → "how the polymer models are terminated".
- **Resolve every `respectively` and every ambiguous reference against the source before touching
  it.** In the stress test a `(ZIF8 and Co-BDC, respectively)` was silently inverted on chemical
  intuition and was wrong. Nothing else in this skill makes you check a `respectively`.
- **Procedural text is tighter: ~25 words, one action per sentence, the same verb for the same
  operation.** Methods, SI protocols and captions **only** — it split two 28/29-word sentences the
  35-word rule left alone and fired on no Results paragraph. Provenance is the one controlled trial
  of simplified technical English (Chervak, Drury & Ouellette 1996, 175 aircraft technicians), which
  found the largest comprehension gain exactly there: hard documents, non-native readers. **Do not
  carry the 25-word cap into Results/Discussion** — hedges and claim scope live there and cost words.
- **When the claim scope and the length rule conflict, the claim scope wins** and the sentence stays
  long. Splitting a caveat away from the claim it scopes is a correctness loss.
- **A checker reporting zero sentences over 35 is more likely broken than right** (lessons-log
  2026-07-30 (v): a markup-defeated splitter reported 10 where the truth was 0).
- Long sentences hide sign errors — splitting one is a correctness pass, not only a style pass
  (2026-07-30 (iii)).

## Three-tier data policy (how to keep ALL data while staying concise)

The journal's own structure reconciles "concise" with "complete". Three layers:

1. **Main-text inline numbers** — only the peak-carrying values (the ones the headline needs).
2. **Main-text tables — default to ZERO.** 12 of 18 generalist papers reference no main-text table at
   all (median 0, range 0–6). A main table needs a justification (in that manuscript: the f_z
   flux-alignment table, which proves coupling ≠ transport). SI pointer density in those papers runs
   ~5.5 per 1000 body words — one punctual pointer roughly every 180 words, which is what "heavy
   inline SI referencing is the norm" actually measures to.
3. **SI = everything else**, each object cited by a **punctual one-clause pointer** from the
   sentence it supports ("…as detailed in Table~S5"). "Cite punctually" = *point to it*, not
   re-tabulate it. Values live in the SI table; the main text gains only the pointer plus at
   most one already-load-bearing number.

Consequences: no datum is deleted — demoted tables move into the SI **verbatim** (do not
recompute; recomputation reintroduces sign/label bugs). SI items are numbered by **order of first
main-text mention**. Every SI figure/table gets ≥ 1 punctual citation, monotonically increasing.

## Journal-structure lessons (Advanced Science / Wiley computational-MD)

- Combined **Results and Discussion** (not split); interpretation sits beside each result.
- Full-length articles run long and figure-rich (Advanced Science comparators ≈ 8,500 words **as a
  raw whole-PDF `pdftotext | wc -w` count, references included** — the same convention as the
  10,484 / 9,230 in `lexicon.md`; ~7 figures). Do not compare that figure to a body-prose word
  count, and re-measure before applying it to an ACS/AIP/Elsevier target. A condensed core + a
  complete SI is in-range. Do not pad, but do not fear elaboration that serves the peak.
- Heavy **inline SI referencing** is the norm — reviewers expect the pointers.
- Open access; double-column VOR. A single-column working file plus a calibrated two-column
  length proxy is enough to judge length before submission.

## Reframing an abstract / intro / conclusions (checklist)

- First sentence names the peak (the one new thing), not the field's background.
- Intro's "in this study we…" states the peak as the contribution; the mechanism/consequence
  follows.
- Every novelty word is defensible against the literature — if a reviewer can name prior art,
  soften to "we show/quantify" and cite it. (Pair this with a novelty deep-dive when the stakes
  are high.)
- Conclusions restate the peak and its one consequence; no new claims, no intensifiers.

## Section shapes (measured; every house override is labelled)

**Abstract — slot map.** Modal shape across 33 hand-coded abstracts: **1 context – 0/1 gap –
1/2 method – 3 result – 1 implication**; 7–8 sentences, ~155 words, ~25 w/sentence; 14/17 close with
exactly one implication sentence. **27 of 33 open on context or gap; only 5 open on the
contribution.** So "first sentence names the peak" is a deliberate **HOUSE OVERRIDE** — keep it, but
say so rather than presenting it as venue practice. Use the slot map to find what is *missing*: in
the stress test it caught an abstract with no context sentence **and** no implication sentence,
which "name the peak first" cannot see. Wiley caps the abstract at 200 words, impersonal, no
references.

**Methods — reproducibility checklist** (past tense, chronological). Every item stated or explicitly
declared absent; "standard settings" is not a value. This produces the largest new output of any
rule here — prose tidying finds none of it. Pairs with R3: a *validated* run is not a *reported* one.

- Force field + version + water model; any modified parameter and its source.
- Software + version, integrator, timestep, thermostat/barostat + coupling constants.
- Box, PBC, solvation, ion concentration, and the box-vs-solute check.
- Sampling: ns per replica x replicas x seeds; equilibration discarded; **which frames were analysed
  and over what time window**; pooled over replicas or taken from one trajectory.
- Analysis parameters as **numbers**: TICA lag and n components, HMM state count, clustering k,
  cutoffs, the block size behind the error bars.
- What the error bar **is** (block average / jackknife n / spread over replicas) — never a bare +-.
- Bounded quantities written as bounded ("N_eff in [1,3] for 3 states") — see the methodology tracker.
- The negative control and how it was randomized, or that there is none.
- **Data availability:** repository, accession/DOI, licence. "Available from the authors on
  reasonable request" is not a statement — 93% of authors who wrote it supplied nothing (Gabelica
  et al., J. Clin. Epidemiol. 150:33, 2022).
- If a parameter was swept, give the range. If it was not, do not claim robustness to it.

**Limitations — name a mechanism, a quantity and a direction.** Write each as *"we did not do X, so
quantity Y is a lower/upper bound (or biased toward Z)"*. "Simulations were of limited length" is
boilerplate; "trajectories are 500 ns, so states with dwell times above ~100 ns are undersampled and
the reported TI is a lower bound" is a limitation. No named quantity and no direction → cut it.
Never delete a limitation to make a result read stronger.

**Captions are read alone — then read against the plot.** Define every symbol, colour, panel label
and error bar; describe what is plotted, not what it means. Then open the **rendered** figure and
read the axis against the caption. A caption describing a plot nobody made survives every prose pass
("(b) Mean level of each property per bath" over a rank-biserial forest with no means on it,
2026-08-01 (iv)), and a banned word survives inside a rendered PNG annotation where `pdftotext`
cannot see it (ii).

## Venue register — tense and voice are per-PAPER, not per-venue (measured n=15)

Present-tense share of reporting verbs, whole-body count:

| family | aggregate | range |
|---|---|---|
| Wiley Advanced (AFM / Adv. Sci. / Small / Adv. Mater.), n=9 | 43% present | **14% – 83%** |
| Generalist / ACS / AIP control, n=6 | 57% present | **33% – 96%** |

- **Within-venue spread swamps the between-venue difference.** An earlier n=3 reading concluded
  "the Wiley Advanced family reports in the past"; expanding to n=9 **falsified it** — the three
  papers first sampled (Yang2024b 14%, Li2026b 19%, Malay2024 30%) sit at the low end, while
  Qian2022 runs 83%, Shen2026 71% and Vo2025 66%. Do not restore the venue-tense claim without
  re-measuring.
- **Present tense for results is therefore a HOUSE OVERRIDE, not a venue rule.** Keep it. Do not
  "correct" a draft toward past tense because the target is Wiley.
- **What does hold: the Wiley abstract is impersonal.** 7 of 9 Wiley abstracts use `we`/`our` zero
  times (vs 3 of 6 controls), and Advanced Science's guidelines require an impersonal abstract,
  ≤200 words, no references. Check the target's own author guidelines — that is the citable source.
- **Comp-chem body prose uses `we` freely** (median 5.8 per 1k, 2.4× the glossy rate). Do not edit
  first person out of a JCTC/JCP/JPC draft.
- Combined **Results and Discussion** holds outside Wiley too — 12/18 comp-chem papers.
- Passive-voice load is a per-author habit, not a venue norm (0.55–22.18 per 1k inside one family),
  so a passive-reduction pass has no target to hit. Put the action in the verb instead
  (`lexicon.md` → weak verb + nominalization).
- No Physical Review paper exists in the 209-PDF corpus; the PRL register is unmeasured.

## Exemplar-tone calibration (the rubric governs on conflict)

You can derive a target-voice profile from exemplar papers, but **this rubric wins on any
conflict**.

**"Exemplars run intensifier-heavy" does not generalize — the direction was measured backwards.**
On one consistent pipeline the comp-chem family runs *higher* than the glossy one (4.29 vs 3.85 per
1000 w), and across 18 glossy papers the load spans 0.41–6.34. Li 2023 and Wan 2025 were never
measured. **The house override stands — cut the boosters either way** — but measure the actual
target exemplars rather than assuming a direction.

Take from exemplars only:

- **impact-framing** -- anchor the contribution to a concrete trade-off or bound you beat;
  front-load the fold-change and the *surprising* qualifier in the first sentence.
- **numbers-forward cadence** -- lead paragraphs and sentences with the measured value. This one is
  genuinely theirs: the glossy family carries ~28% more numeric tokens per 1000 words than the
  comp-chem family (55.5 vs 43.2).
- **table-pointer discipline** -- one punctual pointer per SI object.

Cut the exemplars' boosters ("strong", "remarkable", "synergistic" as a claim word) and keep the
house **figure-first, present-tense** Results openers — both labelled overrides above.

## Answering a review (PI round or referee report) — four gates

The prose rules are unchanged; these are the gates that are specific to a revision round. Working
example: a real changes file (v4->v7, PI revision round) — organized by **artifact** (figures,
captions, paragraph order, numbers, vocabulary, robustness, check-backs), not by comment, because a
word-level diff shreds rewritten captions. A journal referee report additionally *requires* a
point-by-point letter in the referee's own numbering; the gates below apply to both.

1. **Verify every claimed change landed — as a script, not a read-through.** Diff the revised `.tex`
   and re-derive the numbers. The strong form is `analysis/verify_v7_numbers.py`: pull each number
   *out of the manuscript* by an anchored regex, re-derive it from the source tables, and require
   every decimal in the rewritten sections to be covered by a verified claim — **a number that no
   check touches fails the run** (73 numbers, 0 uncovered). A letter claiming a change that is not
   in the file is the worst failure available here.
2. **Re-derive every number the reviewer quotes back at you.** Theirs may be from the wrong
   condition: an illustrative C = 0.95 was a *pure-gas* value inside a request to rebaseline onto
   the *mixture*, where the same point is 0.65 (2026-07-31).
3. **Do not silently obey and do not silently refuse.** If the requested framing is not supported by
   the code, propose the honest substitution, say why in one clause, and mark it as needing their
   agreement — "non-averaging at the molecular level" → **coupling strength vs kinetic persistence**,
   because TI is HMM dwell heterogeneity on the same collective coordinate, not a per-molecule
   quantity. Collect these in one explicit *things to check back* list rather than burying them.
4. **Literal spec in the main figure, robustness variant in the SI**, and say in one clause that you
   did. That answers the referee without contradicting the PI. State what the variant preserves and
   what it does *not*: "the angles shift by up to 5.4°, so *direction unchanged* would overstate it."

Claim verbs follow the measured ladder above — a rebuttal is exactly where `prove` and `clearly
demonstrate` creep back in. Every added citation must resolve in the `.bib` and come from a real
search, never a remembered title.

## Gated multi-agent review (full clean pass) + methodology-accuracy checks

For a whole-manuscript clean pass, run **one agent per section** plus **cross-cutting trackers**
(novelty/impact, methodology, physicochemical) and a **reconciler** that splits edits into SAFE
(apply) vs AUTHOR-DECISION (surface, do not apply).

- **Never change a number silently.** The physicochemical tracker cross-checks every inline value
  against the source CSVs and flags value/label issues (this session: a Table-1 f_z of 0.69 that
  should be 0.68; a "CL in Angstrom" that was really collectivity C).
- **Methodology-accuracy = referee landmines.** Flag overstated method claims: "independent of
  state count" (it is a *bounded* quantity -- e.g. N_eff in [1,3] for 3 states), "robust to N
  states" (needs a sweep that is not in scope), "one model across systems" (really a *per-system
  shared basis*). Flag equation-vs-tool convention mismatches (nematic S written as <uu^T> - I/3
  gives a [0, 2/3] range while the cited freud tool returns [0, 1]).

## Delivery, voice, encoding (cross-refs)

- Delivery is BEFORE→AFTER diffs through an accept/refuse/modify gate; preserve voice, LaTeX
  structure, `\cite`/`\ref` keys; never change the narrative. (Full contract in SKILL.md.)
- Encoding hygiene and the copy-paste code-block rule are in SKILL.md step 5 and the lexicon.


## Reviewer translation -- defining a descriptor

A descriptor defined by a formula must ALSO be defined by three things, at first use:

1. what a **large** value means in the reader's own field;
2. what a **small** value means;
3. **what it is not.**

Evidence (2026-09-28): a co-author from the application field read a draft that defined a ratio
descriptor and stated what a large value does not mean -- and still asked whether it could be read as
a higher energy barrier. Saying what a quantity is not, once, in the reader's vocabulary, is cheaper
than the round trip.
