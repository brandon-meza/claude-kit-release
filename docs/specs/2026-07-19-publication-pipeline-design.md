# Roadmap spec — Parallel publication pipeline

**Status:** scaffold (not built). Execute in a fresh session in the kit.

## Goal
One autonomous pass from results to reviewer-ready deliverables: rebuilt figures, a change-tracked
PDF, and every text artifact linted for encoding/escape hazards — each committed green. Targets the
manuscript friction seen in `a transport-analysis project` and `a silk-properties project`.

## Architecture
A Workflow fanning out three agents against a manuscript dir, each with its own gate; barrier at the
end reports only when all three are green.
- **Agent A — figures.** Rebuild with harmonized fonts, PCA loadings, shared palette (dataviz
  skill). Gate: every figure renders with no matplotlib error.
- **Agent B — change-tracked PDF.** `latexdiff old.tex new.tex` → `latexmk -pdf`. Gate: compiles
  clean; auto-fix brace/f-string/`\&` errors (R6) and recompile.
- **Agent C — encoding lint.** Run the `encoding-lint` logic over every `.tex`/`.py`. Gate: zero
  non-ASCII (Cyrillic/smart quotes), zero unescaped `&`, zero f-string↔LaTeX brace collisions.

Each agent commits its deliverable on green; the orchestrator reports a summary after the barrier.

## Tools
Workflow (parallel) · dataviz · encoding-lint · `/difftrack` (latexdiff) · git.

## Inputs (parameterized)
Manuscript dir: `template.tex`/`main.tex`, `figures/`, source data, and the baseline `.tex` to diff.

## Out of scope
Writing manuscript prose or scientific content.

## Acceptance
On a real manuscript project: produces rebuilt figures + `diff.pdf` (compiles) + a clean lint report
in one pass. An injected `\&` and a pasted Cyrillic char are caught by Agent C **before** commit.
