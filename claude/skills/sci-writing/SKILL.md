---
name: sci-writing
description: >-
  Use when polishing scientific-manuscript prose for a high-impact journal — abstract,
  introduction, results, discussion, conclusions, or figure captions — before sending a
  draft to a PI or co-authors, or when the user says "polish", "tighten", "last brush",
  "figure-guided", "controlled vocabulary", "too metaphorical", "Wiley/Advanced Science
  style", or "make it read like Daniel" — and when answering a review round: "response to
  reviewers", "rebuttal", "point-by-point", "referee report", "revision letter", "changes
  document". Symptoms: coined/metaphorical terms, intensifiers, run-on chained sentences,
  buried figure references, novelty overclaim, pasted Unicode in LaTeX, main-text numbers that
  belong in the SI, a letter claiming changes nobody diffed against the manuscript, numbers
  quoted back at you from the wrong condition.
metadata:
  type: technique
---

# Scientific Writing (figure-guided, controlled-vocabulary polish)

## Overview
**A high-impact manuscript makes one point per figure and one idea per sentence, in words a reviewer cannot ask you to justify with an extra calculation.** Polish tightens prose *without* touching the paper's argument, its numbers, or the author's voice. This skill is a living rubric: it accretes every new banned term and lesson into `references/`, so each pass starts sharper than the last.

## When to use
- Tightening any manuscript prose for a Wiley / high-impact venue; a "last brush" before a PI or co-author sees it.
- Removing metaphor/coined jargon, intensifiers, or run-on sentences; enforcing a controlled vocabulary.
- Writing or fixing figure captions; deciding what stays in the main text vs. the SI.
- **Not for:** changing the science, the storyline, or any value — that is the author's call (see the Delivery contract).

## The polish workflow
1. **Read the target and its figures first.** Open **observation** paragraphs by naming the figure ("Figure~X shows…"), then interpret ("These results show…") — a **house override**, not venue practice: only 3–15% of figure references in 36 accepted papers sit in subject position (`references/rubric.md`). Do not force it onto a mechanism/interpretation beat, and check the named panel contains the cited analysis. Present tense for results, past tense for Methods — also a house override; tense is a per-paper choice in the corpus, not a venue norm (`references/rubric.md` → Venue register).
2. **One idea per sentence** (≤ ~35 words). Split every chained/run-on sentence; delete restatements of the intro.
3. **Controlled vocabulary.** Pick 2–4 interpretive terms for the paper, define each once, then reuse that exact word. Replace every coined/metaphorical term and every intensifier from **`references/lexicon.md`** (the living banned list). Let the number carry the degree — cut "substantially/exceptional/pronounced/Importantly", and novelty claims ("first ever", "proves"). When the plain replacement is a *measured quantity you don't have in front of you* (e.g. an f_z value), use a neutral description and flag that the stronger measured-quantity form needs the value — never invent it. **Never delete an intensifier inside a negation, a comparison, or a citation of prior work** — that *strengthens* the claim (`does not strongly affect` → `does not affect`). Keep it or state the bound; see the negation guard in `references/lexicon.md`.
4. **Three-tier data policy.** Inline only peak-carrying numbers; keep one main table if it proves the crux; send everything else to the SI with a *punctual* one-clause pointer ("…, Table~S6"). No data is dropped — it is relocated and cited. Detail: **`references/rubric.md`**.
5. **Encoding hygiene — check the render path FIRST.** *LaTeX targets:* no pasted Unicode — `₂`→`$_2$`, `−`(U+2212)→`$-$`, `×`→`$\times$`, en-dash→`--`, reject Cyrillic look-alikes; `&`→`\&`; watch f-string vs LaTeX brace collisions in generator scripts. Pasted Unicode is a *fatal* compile error — scan for it. *HTML/weasyprint targets: the rule INVERTS* — literal Unicode is correct and `&`→`&amp;`, not `\&` (lessons-log 2026-07-30).
6. **Feed the skill.** Before finishing, append any newly-seen coined term/intensifier to `references/lexicon.md` and a one-line dated note to `references/lessons-log.md`. This step is what makes the skill improve; do not skip it.

## Delivery contract (how the edit is returned)
Return edits as **BEFORE (verbatim) → AFTER**, section by section, so the author can accept / refuse / modify each — never a silent bulk rewrite. Preserve the author's voice, the LaTeX structure, and all `\cite`/`\ref` keys. Ground every number against the source data. **Never change the paper's narrative or argument.** When printing a block for copy-paste, use a fenced code block with each paragraph on one unwrapped line and no blank lines inside a LaTeX block. Close every pass with a one-line **Claim calibration**: which claims were weakened, which were strengthened (including by a deletion), and any whose verb outruns its evidence.

## Quick reference
| Symptom | Fix |
|---|---|
| Coined/metaphor term (escort, funnel, scaffold, bottleneck, dynamic filter) | Swap per `references/lexicon.md`; if no plain equivalent, state the measured quantity |
| Intensifier (substantially, exceptional, pronounced, Importantly) | Delete; the value carries the degree |
| Novelty overclaim ("first", "never seen", "proves") | State what the data show; cite the closest prior work |
| Run-on with 3 "and…and" clauses | Split into one-idea sentences |
| Paragraph opens on a claim, not a figure | Reorder to "Figure~X shows…" |
| Descriptive number crowding the main text | Move to an SI table; leave a punctual pointer |
| `₂ − × –` or `&` in LaTeX | `$_2$ $-$ $\times$ -- \&` — scan before returning (HTML target: inverts) |
| Intensifier sits inside a negation / comparison / cited result | **Do not delete it** — that strengthens the claim; state the bound instead (`lexicon.md` negation guard) |
| Claim verb outruns the evidence (`proves`, `confirms`, `reveals`) | Default to `show`; `prove` = 11 hits in 192,000 words (`rubric.md` → Claim verbs) |
| Sentence long, or its point buried mid-clause | Read the last five words; put the finding in the stress position (`rubric.md` → Sentence architecture) |

## Common mistakes
- **Rewriting instead of tidying.** The change tracker should show targeted edits, not a wholesale replacement. Tidy in place.
- **Changing a number "for consistency".** Numbers come from source data; if one looks wrong, flag it — don't edit it.
- **Trading one metaphor for another.** "productive coupling" → "flux-aligned coupling" is still coined; prefer the plain sign (in-phase/out-of-phase).
- **Skipping the feed step**, so the next session re-learns the same banned term.

## Red flags — STOP
- You are about to bulk-replace a section (→ before/after diffs instead).
- You changed the storyline or a value (→ out of scope; that's the author's).
- You returned LaTeX without scanning for Unicode/`&`.
- You finished without updating `references/lexicon.md` / `lessons-log.md`.
- You added a `\cite` key you did not retrieve (→ every added citation must resolve in the `.bib` and come from a real search — Scopus/PubMed — never a remembered title or a plausible-looking key).

Full rubric — venue register, claim ladder, sentence architecture, section shapes → **`references/rubric.md`**.
Living lexicon (banned terms, negation guard, measured budgets) → **`references/lexicon.md`**.  Dated lessons → **`references/lessons-log.md`**.
Answering a review (PI round or referee report) — the four gates → **`references/rubric.md`**.
