# Living lexicon — banned terms, replacements, intensifiers

**This file is append-only and grows every pass.** When a polish turns up a new coined term,
metaphor, or intensifier, add a row here (and a dated note in `lessons-log.md`). That accrual is
how the skill improves. Do not delete rows — a retired term may resurface in a new draft.

## Coined / metaphorical terms → replacement

Preferred replacement is the plain sign or the measured quantity, not another metaphor.

| Banned term | Replace with |
|---|---|
| escort / escort regime | positive (in-phase) coupling |
| counter-relaxation | negative (out-of-phase) / anti-coupling |
| dynamic funneling / funnel / funnels | delete; state the observed f_z (flux alignment) |
| dynamic filter | delete; state the observed f_z differences |
| quasi-rigid scaffold / scaffold | framework; describe the MOF by its measured f_z ≈ 0.5 |
| collective bottleneck / bottleneck | trapping / high-trapping (state / TI value) |
| regime locking / regime-locking | discrete state selection, not interpolation |
| amplify-and-polarize / amplify / polarize | state the measured change (e.g. "increases toward ±1") |
| productive coupling | flux-aligned coupling |
| dynamical compatibility | delete |
| coupling topology | coupling pattern |
| dynamically embedded / host slow manifold | state the sign plainly (in-phase / out-of-phase) |
| dynamic funnel / funneling of gases | delete; report the directional (f_z) evidence |
| landscape (free-volume / transport landscape) | architecture / transport behavior |
| design axis | design parameter |
| bridge ("physically interpretable bridge") | link |
| dichotomy | contrast / two regimes |
| synergistic (as a claim word, esp. on a section heading or figure caption) | non-averaging (was "non-additive"; superseded 2026-07-31) |
| non-linear / non-linearity (for "not the mean of the components") | **non-averaging** — a PI-supplied correction: "linear" covers the general `y = ax + bz`, and coefficients `a, b` that fit the data usually exist, so "non-linear" is not the claim being made |
| non-additive (same context) | **non-averaging** — "additive" would mean `X(AB) = X(A) + X(B)`, which nobody claims either; state the actual comparison, composite vs the **mean** of its components |
| emergent (attached to generic "transport mechanisms") | delete; reserve "emergent"/"synergistic" strictly for the coupling observable |
| next-generation (membranes) | drop the qualifier |
| concentrating ("CO$_2$-concentrating ... state") | drop; name the measured basis (high-collectivity, high-trapping) |
| on a structural footing / structural footing | relate to / interpret against the (folded) structure |
| hub-and-spoke network (as descriptor) | name the hub by its degree; state that H1 has the fewest contacts |
| knob / recipe knob (for a design parameter) | design parameter (same rule as "design axis"); 0 occurrences in the Malay exemplars |
| master variable | state it plainly — e.g. "composition is the dominant correlate of function in citrate" |
| write / writes (as in "the knobs write two readouts") | set / determine |
| owns (as in "the readout composition owns") | sets |
| bedrock (as a layer name in an explainer) | name the layer by what it contains (intrinsic property-property laws) |
| gate / gates / gating **when a paper already uses `switch`** | pick one word and keep it; see the synonym-family lesson |
| decides whether **when a paper already uses `switch`** | same — collapse onto the chosen word |
| channel / channels (as a stand-in for a measured property) | the readout, or the property's own name |
| controls whether / determines whether / dictates whether / "X's control over" | collapse onto the paper's chosen on/off word |
| read out into / read out mechanically (verb) | translated into — keep "readout" as a NOUN only |
| law / laws (for an n < 50 empirical correlation) | coupling / bath-invariant coupling |
| lever (as in "the main design lever") | the strongest predictor of |
| companions (as in "its property companions") | the properties loading with it |
| separateness | acceptable, but never upgrade it to independent / orthogonal / uncorrelated |
| yardstick (for a measured noise floor) | the floor / the run-to-run floor — name the quantity, do not compare it to a ruler |
| partner chain / partner protomer **when the text already uses "the other protomer"** | collapse onto one — same synonym-family rule as gate/switch |
| coupled object (for a multi-chain assembly) | coupled dimer — name the object, not its abstraction |

## Intensifiers / overclaim → cut — **hedges are NOT on this list**

Delete these; let the number or the citation carry the weight. **A hedge is not an intensifier.**
`suggest`, `may`, `could`, `likely`, `is consistent with` carry claim strength and appear in 14–17
of 18 papers in both corpora — never sweep them, and put one back if a pass left an inference with
no hedge in it (`rubric.md` → Claim verbs, hedge floor). Before deleting any row below, apply the
negation / comparison guard that follows the table.

| Cut | Why |
|---|---|
| Importantly / Notably / It is important to note | filler; the sentence stands on its own |
| substantially / significantly (non-statistical) | the value states the magnitude |
| exceptional / exceptionally | subjective; give the number |
| pronounced / marked / strong (as a qualifier) | the value states it |
| fundamentally / completely / entirely | rarely true; overclaim |
| novel / first ever / never seen before / unprecedented | soften to "we show / quantify"; cite closest prior art |
| We believe / We think / clearly | not evidence |
| barely moves / hardly changes | give the value and the floor it sits inside |
| loses most of its X | give the value |
| proves / demonstrates conclusively | "is consistent with" / "supports" |
| strong / strongly | THE #1 residual intensifier this session (9+ hits); replace with the measured quantity (\|DCC\| -> +-1) or delete |
| effectively (as in "effectively unpredictable") | delete; the negative R² states it |
| securely (as in "most securely established") | "most secure", or give the q value |
| "each is strong" (a clause whose only content is degree) | delete; the values precede it |
| independently confirms | re-expresses / is consistent with — PCA on the same columns is NOT independent evidence |
| **false positives — do NOT flag these** | `rather than` (comparative); `well` in "how well it is aligned" (adverb of manner); `strong` inside a defined effect-size band ("excludes a strong coupling, \|ρ\| >= 0.5"). Grep the collocation, not the word. |
| very | rank 1–3 in both corpus passes (38 / 58 hits), no row until 2026-08-03. Delete, or give the number. |
| highly | ties `very` (38 / 51 hits). Same fix. |
| key (adjectival: "key parameter", "key role") | 21 / 28 hits. Name the quantity that makes it key. |
| critical / critically (as a degree word: "may be critical for") | 36 / 18 hits. Delete or give the number — **read the thermodynamic false-positive row below first.** |
| in sharp contrast to / directly in line with | survived both passes of a stress test with no row anywhere. Delete `sharp` / `directly`; the comparison carries itself. |
| **false positive — `critical` as a thermodynamic term** | `critical (solution) temperature`, LCST/UCST, `critical point / density / exponent / micelle concentration`, `critical flow speed`. **72 of 90 `critical*` hits** in an 18-paper comp-chem corpus were this; one LLPS paper contributed 68 and read as a 3× intensifier outlier (14.12 → 7.21 per 1k) until the collocation was excluded. Directly on our topics. **Ship this row and the `critical` degree-word row above together, or ship neither** — alone the ban kills three technical terms to catch one booster. |
| **false positive — `strong` modifying a named physical interaction** | `strong/stronger/strongly` + interaction, adsorption, binding, bond, coupling, affinity, electrostatic, hydrogen-bond, dispersion, attraction, repulsion — standard energetics in MD/DFT writing. **29 of 67 hits (43%)**; one paper was 9 of 15. Also exclude subscripted variable names (`b_p,strong`, 4 hits). **The `strong / strongly` row above STAYS — this scopes it, it does not replace it.** The existing "defined effect-size band" carve-out is far too narrow: it fired 0 times in 18 papers. |
| **null control — `significant` next to a p-value** | Fires **0 times in 36/36 papers** across both corpora. In MD/DFT/CG writing `significant` is always rhetorical, never statistical. Keep the check (it is free) but do not expect it to save a hit. |

### Before deleting any intensifier: the negation / comparison guard

**Deleting an intensifier inside a negation or a comparison STRENGTHENS the claim.** This is a
defect the rows above *create*. It fired in three of six paragraphs in a controlled stress test over
accepted papers (2026-08-03):

| Original (correct) | What a naive sweep produced (wrong) |
|---|---|
| does not **strongly** affect the qualitative behavior | does not affect the qualitative behavior |
| does not exhibit a **pronounced** globule-stretch transition | does not exhibit a globule-stretch transition |
| neither causes dissociation nor a **significant** change in concentration | …nor a change in concentration |

- An intensifier under a **negation**, a **comparative**, or a **hedge** is load-bearing. Keep it, or
  replace it with the bound — "nor change the dense-phase concentration **by more than the
  uncertainty in Table 1**".
- The same holds inside **cited prior work**: deleting `rather` from "a rather abrupt transition"
  misreports someone else's result. That is a citation-accuracy edit, not a style edit.
- Any change in claim strength, **in either direction**, goes in the claim-calibration line of the
  delivery contract. A strengthened claim is AUTHOR-DECISION, never SAFE — including one produced
  by a deletion.

## Weak verb + nominalization → action verb

Fired in every paragraph of a six-paragraph stress test, small each time. Grep
`perform|conduct|carry out|provide|exhibit|undergo|take place|is observed|a comparison was made`
followed within four words by a `-tion/-ment/-ance/-ity` noun, and collapse the pair.

**Use the collocation, not a density threshold.** Accepted papers run 51 (generalist) to 60
(comp-chem) nominalizations per 1000 body words — one every 17–20 words — and every paragraph
tested sat under that, so a ceiling never fires. This is a trim, not a purge.

| Pattern | Fix |
|---|---|
| performed a calculation of the diffusivity | calculated the diffusivity |
| carried out an analysis of | analysed |
| provides an improvement in | improves |
| exhibits an increase in | increases |
| a comparison was made between | we compared |
| is observed to undergo a transition | transitions |
| with the increase in pressure | as pressure increases |
| upon the addition of salt | adding salt |
| for the development of force-field-based tools | for force-field-based tools |

## Controlled vocabulary — per-project sets

**The banned-term table above is global; this section is NOT.** Each manuscript gets its own small
set of interpretive terms. Do not carry one paper's set into another — the terms are tied to that
paper's measured quantities, and reusing them imports the wrong operational definitions.

### How to derive a set for a new project (exemplar-driven)

Given the target venue's exemplar papers (the ones the PI points to), derive rather than invent:

1. `pdftotext` each exemplar; count candidate interpretive nouns for the material system.
2. **Prefer the words the exemplars already use** for the same physics — those are the terms a
   reviewer in that community reads without friction.
3. **Check your own draft's metaphors against the exemplars.** A house metaphor with *zero*
   occurrences across the exemplars is evidence to replace it, not merely a style preference. This
   is the strongest, cheapest argument available for cutting a coined term.
4. Keep the set to 2–4 terms. Define each **once**, operationally, tied to the measured quantity.
5. **Measure the exemplars' intensifier load** (hits per 1000 words) and use it as the budget for
   the draft, rather than an absolute ban that no real paper meets.
6. Record the resulting set below, labelled by project, with the exemplars it came from.

### Mixed-matrix membranes / transport — exemplars: `advs.201903419`, `adfm.202418863`

Allowed set: **{coupling/correlation, collectivity, trapping, non-averaging}**

- **coupling / correlation** — the signed dynamic cross-correlation between gas and host motion;
  sign = in-phase (+) vs out-of-phase (−). Method name "dynamic cross-correlation (DCC)" kept only
  in Methods.
- **collectivity (C)** — mean |DCC|; how many modes move together.
- **trapping (TI)** — max/median dwell; how strongly a state is retained.
- **non-averaging** (added 2026-07-31, PI-supplied) — the composite value differs from the mean of
  its two component phases measured under the same feed. Define it **once**, operationally, at
  first use. Replaces both `non-additive` and `non-linear` everywhere in this manuscript.
  Caution: TI is *not* a molecular/trajectory-level quantity — it is HMM dwell-time heterogeneity
  on the same collective coordinate C is built from. Do not write "collective level vs molecular
  level"; the defensible pair is **coupling strength** vs **kinetic persistence**.

### Biomimetic spider silk (a biomimetic-silk manuscript) — exemplars: Malay 2020 (Sci. Adv.), Malay 2024 (Adv. Funct. Mater.)

Exemplar location: the local exemplar library (Malay 2020, 2024)
(`*s.pdf` = their SIs).

Allowed set: **{coupling, readout, designability}** plus the one permitted narrative verb **switch**.

- **coupling** — the signed Spearman association between two measured quantities. State the sign.
  Once defined, do not drift to "link", "relationship" or "association" as synonyms.
- **readout** — a measured structural property: crystallinity (how much crystalline material) and
  azimuthal peak width (how well aligned). *Ours, not the exemplars'* — they name the properties
  directly. Justified only because the two-readout framing needs the abstraction; do not add
  further abstractions of this kind.
- **designability** — leave-one-out cross-validated R² from the four design parameters, threshold
  0.25.
- **switch** — the bath determining whether composition→function couplings appear. Both exemplars
  use "switch", so it is in-style. **One word only:** `gate`, `gating` and `decides` were all doing
  this job in parallel and were collapsed onto `switch` (see the synonym-family lesson below).

Measured exemplar profile, used as the budget for this manuscript:

| quantity | Malay 2020 | Malay 2024 |
|---|---|---|
| length | 10,484 w / 13 pp | 9,230 w / 12 pp |
| intensifier load | 1.7 per 1000 w | 1.7 per 1000 w |
| their residual intensifiers | highly, notably, critical, strong | highly, notably, critical, pronounced |
| interpretive nouns used | order/ordering 14, hierarchical 11, nanofibril 13, orientation 3 | hierarchical 17, order 9, alignment 2 |
| `knob` / `gate` / `readout` / `master variable` / `landscape` / `write` / `dial` | **0** | **0** |
| `switch` / `axis` | 1 / 3 | 1 / 6 |

The zero row is the load-bearing one: it is why `knob` → `design parameter` and the removal of
`gate` are exemplar-supported rather than taste.

### The budget is only a measurement if its convention travels with it

Two independent passes over the **same two exemplar PDFs** returned **1.81 / 1.73** and
**3.26 / 3.78** hits per 1000 words. Both were right. The 1.7 above reproduces only under:

- **term list** = the intensifier table in this file plus the recorded residuals (highly, notably,
  critical, strong, pronounced, exceptional);
- **denominator** = raw `pdftotext file.pdf - | wc -w` of the **whole PDF, references included** —
  that is exactly what the 10,484 / 9,230 word counts above are;
- **extraction** = ligatures normalised first (U+FB00–FB04). `\bsignificant\w*` silently misses
  `signiﬁcant`; one paper lost 5 hits that way.

Record all three beside every budget you store. **A budget without its list and its denominator is a
number, not a measurement** — and under R3 it is worse than none, because the next pass will verify
against it and be confidently wrong. On this convention the 18-paper corpus median is 2.3 per 1000,
so 1.7 sits near the 25th percentile: **strict but ordinary**, which is the defensible way to quote
it to a co-author. Never compare it to a figure measured on body prose only.

## Encoding hazards (LaTeX) — scan before returning any .tex

| Hazard | Correct LaTeX | Note |
|---|---|---|
| `₂` `₃` (Unicode subscript, U+2082…) | `$_2$` `$_3$` | pasted from a rendered PDF → **fatal** compile error |
| `−` (U+2212 minus) | `$-$` or `--` in ranges | looks identical to `-`; scan explicitly |
| `×` (U+00D7) | `$\times$` | |
| `–` `—` (en/em dash) | `--` `---` | |
| Cyrillic look-alikes (а, е, о, р, с) | retype the Latin letter | reject pasted mixed-script text |
| `&` (bare) | `\&` | outside tabular |
| f-string `{…}` colliding with LaTeX `{}` | double the braces `{{ }}` in generators | matplotlib/py builders |
