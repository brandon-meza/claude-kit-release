#!/usr/bin/env bash
# claude-kit installer — symlinks skills, imports rules into CLAUDE.md, merges hooks, links AGENTS.md.
# Idempotent. Backs up ~/.claude/CLAUDE.md and settings.json before editing.
set -euo pipefail
KIT="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
mkdir -p "$CLAUDE_DIR/skills"
echo "claude-kit install  <-  $KIT"

# 1. Skills (symlinked; Claude Code follows symlinks and dedupes).
#    Iterate every skill directory so the installed set never drifts from the kit
#    as skills are added/removed (no hand-maintained list to fall out of sync).
for d in "$KIT"/claude/skills/*/; do
  [ -d "$d" ] || continue                      # skip if the glob didn't expand
  s="$(basename "$d")"
  ln -sfn "$KIT/claude/skills/$s" "$CLAUDE_DIR/skills/$s"
  echo "  skill  ~/.claude/skills/$s"
done

# 2. rules.md via @import in ~/.claude/CLAUDE.md (kit stays source of truth)
CM="$CLAUDE_DIR/CLAUDE.md"; IMPORT="@$KIT/claude/rules.md"; touch "$CM"
if ! grep -qF "$IMPORT" "$CM"; then
  cp "$CM" "$CM.bak.$(date +%Y%m%d%H%M%S)" 2>/dev/null || true
  { echo ""; echo "# --- claude-kit rules (managed; edit in the kit, not here) ---"; echo "$IMPORT"; } >> "$CM"
  echo "  rules  appended @import to $CM  (accept the one-time import approval in your next session)"
else
  echo "  rules  @import already present"
fi

# 3. Hooks merged into settings.json (non-blocking PostToolUse on Edit|Write)
chmod +x "$KIT"/claude/hooks/*.py 2>/dev/null || true
KIT="$KIT" SETTINGS="$CLAUDE_DIR/settings.json" python3 - <<'PY'
import os, json, shutil, time
kit = os.environ["KIT"]; sp = os.environ["SETTINGS"]
try:    d = json.load(open(sp))
except Exception: d = {}
cmds = {"encoding-lint": f"python3 {kit}/claude/hooks/encoding-lint.py",
        "merge-guard":   f"python3 {kit}/claude/hooks/merge-guard.py"}
post = d.setdefault("hooks", {}).setdefault("PostToolUse", [])
grp = next((g for g in post if isinstance(g, dict) and g.get("matcher") == "Edit|Write"), None)
if grp is None:
    grp = {"matcher": "Edit|Write", "hooks": []}; post.append(grp)
existing = {h.get("command") for h in grp.setdefault("hooks", []) if isinstance(h, dict)}
added = [n for n, c in cmds.items() if c not in existing]
for n, c in cmds.items():
    if c not in existing: grp["hooks"].append({"type": "command", "command": c})
# status line: register only if absent, so a hand-rolled one is never clobbered
sl_added = False
if "statusLine" not in d:
    d["statusLine"] = {"type": "command", "command": "bash ~/.claude/statusline-command.sh"}
    sl_added = True

if added or sl_added:
    if os.path.exists(sp): shutil.copy(sp, sp + ".bak." + time.strftime("%Y%m%d%H%M%S"))
    os.makedirs(os.path.dirname(sp), exist_ok=True)
    json.dump(d, open(sp, "w"), indent=2)
if added:   print("  hooks  added: " + ", ".join(added))
else:       print("  hooks  already present")
if sl_added: print("  status registered statusLine in settings.json")
else:        print("  status statusLine already configured")
PY

# 4. Status line script (symlinked, so edits in the kit are live immediately)
SL="$CLAUDE_DIR/statusline-command.sh"
if [ -e "$SL" ] && [ ! -L "$SL" ]; then
  cp -p "$SL" "$SL.bak.$(date +%Y%m%d%H%M%S)"        # preserve a pre-existing real file
  echo "  status backed up your existing $SL"
fi
ln -sfn "$KIT/claude/statusline-command.sh" "$SL"
chmod +x "$KIT/claude/statusline-command.sh"
echo "  status ~/.claude/statusline-command.sh"

# 5. Codex AGENTS.md
mkdir -p "$HOME/.codex"
ln -sfn "$KIT/codex/AGENTS.md" "$HOME/.codex/AGENTS.md"
echo "  codex  ~/.codex/AGENTS.md"

cat <<EOF

Done.
  • Next new session accepts the CLAUDE.md import ONCE, then rules load automatically.
  • Skills:  /validate  /handoff  /resume  /ultraplan
  • Hooks:   edit a .py containing '\\&' and encoding-lint will flag it.
  • Codex:   ~/.codex/AGENTS.md is linked; if your Codex reads only project-level AGENTS.md,
             symlink $KIT/codex/AGENTS.md into that project root instead.
EOF
