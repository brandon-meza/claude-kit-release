# claude-kit

Personal Claude Code + Codex kit for Brandon's computational-chemistry work (MD / LLPS / manuscripts).
Source of truth for global skills, working rules, hooks, and the Codex mirror. Installed by symlink,
so one `git pull` updates every project.

## Install
```bash
bash install.sh
```
Symlinks every skill into `~/.claude/skills`, adds a one-line `@import` of `claude/rules.md`
to `~/.claude/CLAUDE.md`, merges two hooks into `~/.claude/settings.json` (with backups), symlinks
`claude/statusline-command.sh` to `~/.claude/` and registers it as `statusLine` if you have none,
and links `codex/AGENTS.md` to `~/.codex/AGENTS.md`. Idempotent — an existing `statusLine` setting
or a real status-line file is backed up, never clobbered. On the next session, accept the one-time
external-import approval.

## Layout
```
claude/rules.md              R1–R7 + "your words → skill" map (the @import; always loaded, kept lean)
claude/skills/               validate · handoff · resume · ultraplan  (SKILL.md + on-demand references/)
claude/hooks/                encoding-lint.py (R6) · merge-guard.py (_x/_y)   — non-blocking warnings
claude/statusline-command.sh  two-line status line: model | effort | ctx | usage meter | reset
codex/AGENTS.md              Codex mirror: rules + validation checklist inline
docs/specs/                  design spec
CONTEXT.md                   self-contained reload doc: analysis, decisions, roadmap
```

## Skills (trigger on words already in use)
| Skill | Fires on | Does |
|-------|----------|------|
| `/validate` | validate, gate, asserts, "is it running right" | asserts columns/families/filters/PBC/parser/files/controls/counts before "validated" |
| `/handoff`  | handoff, checkpoint, pause, package for HPC | writes/append the project ledger + reload prompt |
| `/resume`   | resume, whats next | reconstruct state from docs/memory/plans → one-para state + next action |
| `/ultraplan`| ultraplan, deep plan | exhaustive plan + per-stage acceptance tests before edits |

## Update / add
Edit files here, `git commit`, `git push`. Changes are live immediately (symlinks). To add a skill:
`mkdir claude/skills/<name>` with a `SKILL.md`, then re-run `install.sh`.

## Codex (AGENTS.md layering)
Codex can't read `~/.claude/skills`, so the same gates are mirrored in `codex/AGENTS.md` (R1–R7 +
the validation checklist, inline).

Codex discovers and **merges** `AGENTS.md` files: the global `~/.codex/AGENTS.md` as the base layer,
plus any `AGENTS.md` found from the git root down to the working directory, with more-specific files
layering on top. `install.sh` symlinks `codex/AGENTS.md` → `~/.codex/AGENTS.md`, so these rules
apply to **every** Codex session globally.

- Project-specific `AGENTS.md` files (e.g. `project-a`, `project-b`, `project-c`) are
  **preserved and layer on top** — `install.sh` never touches them.
- The installer deliberately does **not** symlink into project roots: that could clobber a project's
  own `AGENTS.md`, including deep ones (`…/v6/vamp`) a shallow scan wouldn't see.
- Codex behavioral guidance lives in `AGENTS.md`, **not** in `~/.codex/rules/` — that directory is a
  command-approval allowlist (`prefix_rule(...)`), a separate mechanism.
- To make these rules physically travel inside one repo (so they ship when you push/share it),
  **append** `codex/AGENTS.md`'s content to that repo's `AGENTS.md` — don't replace its
  project-specific text. The global link already covers behavior locally.

Keep `codex/AGENTS.md` in sync with `claude/rules.md` (same R1–R7) when either changes.

## Design principle
Keep the always-loaded footprint tiny: `rules.md` holds one-liners; every procedure/template lives
in a skill's `references/` and is read only when that skill runs.
