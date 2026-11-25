# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

`claude-kit` is **not application code** — it is Brandon's personal configuration kit for Claude Code
and Codex, for his computational-chemistry work (MD / LLPS / manuscripts). It is the versioned
source of truth for global skills, working rules, hooks, and the Codex mirror.

It is installed **by symlink** into `~/.claude` (and `~/.codex`). Consequence: **editing a file here
changes live global behavior for every project immediately** — no rebuild, no reinstall. There is no
"deploy" step; `git commit` + `git push` is how changes propagate to other machines.

## Commands

```bash
bash install.sh        # idempotent: symlink skills + status line, @import rules, merge hooks, link AGENTS.md
```
`install.sh` backs up `~/.claude/CLAUDE.md` and `settings.json` (timestamped `.bak`) before editing
and is safe to re-run. Re-run it only after **adding a new skill** (step 1 globs
`claude/skills/*/`, so a new skill dir needs no hand-edited list — just the re-run) or after a fresh
clone on a new machine. Editing an existing skill/rule/hook needs no reinstall — the symlink already
points here.

There is no build, lint, or test suite. To sanity-check a hook manually, feed it the PostToolUse JSON
it expects on stdin:
```bash
echo '{"tool_input":{"file_path":"/abs/path/to/file.py"}}' | python3 claude/hooks/encoding-lint.py
```

## Architecture

The organizing principle is **keep the always-loaded footprint tiny**: only `claude/rules.md`
(R1–R7 + a word→skill map) is loaded into every session via `@import`. Everything else is loaded
on demand.

- **`claude/rules.md`** — the one always-loaded file. One-liner rules R1–R7 plus the "your words →
  skill" trigger map. Keep it lean; do not inline procedures here.
- **`claude/skills/<name>/`** — one dir per skill (`validate`, `handoff`, `resume`, `ultraplan`,
  `ideate`, `collab-align`, `poster-build`, `scopus-research`, `sci-writing`).
  `SKILL.md` has YAML frontmatter (`name`, `description` — the description is the trigger, written to
  match words already in Brandon's usage) and a short body. Heavy procedure/template/checklist
  content lives in `references/` and is read **only when the skill runs**. Preserve this two-tier
  split when editing.
- **`claude/statusline-command.sh`** — the two-line status line (model | effort | ctx | usage
  meter | reset, then the prompt). Symlinked to `~/.claude/statusline-command.sh`, so edits here
  are live immediately. Reads the session JSON on stdin; the usage meter takes the first
  `rate_limits` window the API actually sends (`seven_day` → `five_hour` → `spend_limit`),
  because those windows are dropped independently without notice.
- **`claude/hooks/*.py`** — non-blocking `PostToolUse(Edit|Write)` hooks. They read hook JSON on
  stdin, and on a hit print `hookSpecificOutput.additionalContext` (a warning Claude sees) and always
  `exit(0)` — they never block the edit. `encoding-lint.py` enforces R6 (non-ASCII, `\&` in Python
  matplotlib strings, f-string/LaTeX brace collisions) on `.tex/.sty/.py`. `merge-guard.py` flags
  leaked pandas `_x/_y` merge suffixes on `.py/.ipynb`.
- **`codex/AGENTS.md`** — the Codex mirror. Codex cannot read `~/.claude/skills`, so R1–R7 and the
  full validation checklist are duplicated here inline. Linked to `~/.codex/AGENTS.md`, so it applies
  to every Codex session globally; project-level `AGENTS.md` files layer on top and are never touched
  by the installer.
- **`docs/specs/`** — design specs for roadmap items (campaign orchestrator, publication pipeline,
  TDD analysis loop). **Scaffolded, not built** — execute in a fresh kit session.
- **`CONTEXT.md`** — self-contained reload doc (why the kit exists, the session analysis it was
  derived from, decisions, roadmap). Read it for full background.

## Invariant when editing

**`claude/rules.md` and `codex/AGENTS.md` must stay in sync.** R1–R7 are duplicated across both (one
as one-liners, one inline with the validation checklist). When you change a rule or the validation
gate in one, change it in the other in the same commit. The README's "Codex" section documents the
layering; keep it accurate if the install behavior changes.

## Conventions

- Skill `description` fields are deliberately keyword-dense — they are the trigger mechanism, matched
  against vocabulary already in Brandon's sessions (see `CONTEXT.md` trigger vocabulary). Don't
  sanitize them into generic prose.
- Rules/skills are terse by design. Match the existing register: imperative, evidence-first, no
  filler. The whole point of R7 is "link, don't inline" — apply it to your own edits here too.
