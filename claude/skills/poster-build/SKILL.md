---
name: poster-build
description: Use when building, iterating, or resuming a print-ready A0/A1 research or conference poster -- a scientific poster presenting a method, framework, or benchmark whose figures come from analysis scripts (matplotlib + CSVs), including updates to an existing build such as the a phase-behaviour pipeline DxMT poster. Symptoms: "build/finish a poster", "make it print-ready PDF", "the poster looks cheap / too much blank space", poster numbers or figures out of sync with the analysis, A0 sizing/font/layout questions.
---

# Poster build

## Overview
Build **dense scientific conference posters** (A0/A1) as a single vector PDF from **LaTeX (`tcbposter`) + Python figure builders**, on a design system that reads as *designed*, with every number on the poster traceable to the analysis.

A capable agent already knows to pick LaTeX/Typst over PowerPoint, avoid template poster themes, use Inter, size type big for A0, and verify with `pdfinfo`/`pdffonts`. This skill is the **delta** those defaults miss: the proven stack, the fill-the-block layout, the figure discipline, and the scientific-honesty layer.

## The proven stack -- don't re-litigate the tool
- **XeLaTeX + `tcbposter`** (tcolorbox poster library). The `columns x rows` grid with `span`/`rowspan` places blocks cleanly -- no hand-rolled column math, no `beamerposter`/`tikzposter` "template" tell. It is installed and battle-tested here. Typst is fine in the abstract but is **not installed**; do not stall the task choosing tools.
- **Fonts:** Inter (body) + Inter Display (headings). Sans, hierarchy by weight. Serif/Computer-Modern was tried and dropped for readability.
- **Figures:** one `make_*figs.py` per figure family; each reads the project's real CSVs and writes **300 dpi PNG** to `figs/`. (Vector PDF is a valid sharper alternative -- author at final size, rasterize only dense data layers.)
- Full scaffold, tokens, and templates: **references/latex-poster-kit.md**.

## What makes it read "designed", not cheap
The recurring failure on a *dense* poster is **blank space inside blocks** (reads unfinished) and **white figures clashing with colored blocks** -- not the generic "add more whitespace".
- **White cards on a soft-tinted page.** `\pagecolor` a soft tint (e.g. `#DBE4F2`); keep blocks white. White figures then sit on white cards with no clash.
- **Fill every block** with a figure+text template: fig-left/text-right, fig-top/text-below, a hero block, or two figures side-by-side. Never a figure floating in a half-empty box.
- **Full-width banner figures must be flat-aspect (~8-10:1)** so they fill the band with no side margins.
- **A0 font scaling:** the `article` class caps the size macros -- `\renewcommand{\normalsize}{\fontsize{28}{36}\selectfont}` (and `\small`..`\LARGE`) up to poster scale, or type is unreadably small.
- Restrained palette: one navy + one orange accent; navy left-rule on normal blocks, orange on hero/conclusions.

## Iterate figures via their builder, and LOOK every round
- **Never hand-edit a PNG.** Change the `.py` builder and re-run it, so the figure stays reproducible from the CSVs.
- After every compile, **render and actually view it**: `pdftoppm -png -r 90 -f 1 -l 1 poster.pdf out` then Read `out-1.png`. A repeated "it still looks cheap" often means stale content -- re-render and re-deliver a fresh PDF each round (R4).
- `tcbposter` needs **two `xelatex` passes** for box positions to settle.

## Scientific-integrity layer (the part generic poster advice omits)
A poster is a publication; hold the manuscript's bar.
- **Grounded numbers only** -- pull every stat from the current analysis exports, not a stale abstract. Keep a FACTS list.
- **No overclaim.** Label exploratory/pending results as such (an unproven correction is an *outlook*, not a result).
- **Order phase classes by propensity** (Soluble -> LLPS -> Aggregate), never alphabetically.
- **Small-n honesty:** report CIs / shuffled-null / p; flag circular or near-tautological metrics.
- Cite **real** papers with real references.
- **REQUIRED:** run **validate** on the numbers and **sci-writing** on the prose before calling a poster done.

## R6 -- keep the .tex ASCII
LaTeX source stays ASCII except intentional CJK, which lives in a font island: `{\jp Kyoto}` (real CJK inside the braces). Check: `grep -nP '[^\x00-\x7F]' poster.tex | grep -v '\jp'` returns nothing.

## Worked example
The full a phase-behaviour pipeline DxMT A0 poster -- exact paths, rebuild command, layout map, grounded-numbers table, guardrails, and the optional interactive Layout Studio -- is in **references/dxmt-poster.md**.

## Common mistakes
| Symptom | Fix |
|---|---|
| Stalls choosing Typst/LaTeX/pptx | XeLaTeX + `tcbposter` (installed, proven). Move on. |
| Type tiny on the A0 | `\renewcommand` the size macros up to poster scale. |
| Blocks look empty / "cheap" | Fill with fig+text templates; flat-aspect banner figs. |
| White figures clash with blocks | Tint the page, keep cards white. |
| Poster number != analysis | Regenerate figs from CSVs; run validate; never hand-edit a PNG. |
| Overclaimed result | Label pending/exploratory honestly; sci-writing pass. |
| Non-ASCII breaks the build | ASCII only; wrap CJK in `\jp`; grep-check. |
