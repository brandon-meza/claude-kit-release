# HPC status line — budget-capped usage meter

Drop-in status line for a Claude Code session on an HPC node that has **no status line configured**.
It reproduces the familiar bar and adds a **self-imposed budget cap**: the meters are rescaled so a
*full* bar equals only a slice (default **15 %**) of the *real* rate-limit window. When you cross
that slice, the meter turns red and prints a **"wait for next refresh"** warning.

```
Opus 4.8 | effort:high | ──── 4% | ●●●●○○ 67% (金 53%) | ⟳ 14:10
                                    └─ 5h meter, rescaled  └─ weekly, rescaled
```

Both windows are capped independently:
- **5-hour** rolling window → the dotted `●●●●○○` meter. Its refresh is the `⟳ HH:MM` already shown.
- **7-day** (weekly) window → the `(金 NN%)` parens. Its refresh is the weekday-kanji + time.

**Honest limitation:** a status line is **display-only**. The warning is a *visual nudge* — it
cannot pause or block Claude. If you need a hard stop, you must stop the session yourself; the bar
just tells you when.

**Data source:** every number comes from the JSON Claude Code pipes to the script on **stdin** each
render (`.rate_limits.five_hour.*`, `.rate_limits.seven_day.*`, `.context_window.*`, `.model.*`,
`.effort.*`). Nothing is read from disk, so there is **no usage file to copy** to the HPC node.

---

## 1. The script

Save as `~/.claude/hpc-statusline.sh` on the HPC node:

```bash
#!/bin/bash
# HPC status line — Brandon. Self-contained (no ~/.config/termtheme dependency).
# Layout: model | effort | ctx | 5h dot meter (rescaled to a self-imposed cap) (week %) | reset [| RAM | CPU]
#
# The dotted 5-hour meter is RESCALED so that a FULL bar == CLAUDE_BUDGET_CAP % of the *real*
# 5-hour rolling window. i.e. you deliberately spend only a slice of the window this session.
# When the real usage reaches the cap the meter turns red and appends a "wait for next refresh"
# warning (the refresh is the ⟳ time already shown).
#
# HONEST LIMITATION: a status line is display-only. The warning is ADVISORY — it cannot pause or
# block Claude. It is a visual nudge to stop, not an enforced stop.
#
# Requires: bash, jq, awk, date (all standard on an HPC login node).
input=$(cat)

# ---- config (override via env) ----
CAP="${CLAUDE_BUDGET_CAP:-15}"        # % of the REAL 5-hour window you allow yourself; full dots == this
CAPW="${CLAUDE_BUDGET_CAP_WEEK:-15}"  # % of the REAL 7-day window you allow yourself; parens rescaled to this
SHOW_SYS="${SHOW_SYS:-0}"             # 1 = also append RAM / CPU segments (off to match the base format)

# ---- theme: Catppuccin Mocha truecolor, inlined so no external file is needed ----
BLUE="137;180;250"; GRAY="108;112;134"; DIM="69;71;90"; TEAL="148;226;213"
GREEN="166;227;161"; PEACH="250;179;135"; RED="243;139;168"; YELLOW="249;226;175"

model=$(echo "$input"  | jq -r '.model.display_name // empty')
effort=$(echo "$input" | jq -r '.effort.level // empty')

# ---- context window: thin 4-cell bar ----
ctx_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
ctx_filled=""; ctx_empty=""
if [ -n "$ctx_pct" ]; then
    cw=4
    cf=$(awk -v p="$ctx_pct" -v w="$cw" 'BEGIN{f=int(p*w/100+0.5); if(f>w)f=w; if(f<0)f=0; print f}')
    ce=$((cw-cf))
    for ((i=0;i<cf;i++)); do ctx_filled+="━"; done
    for ((i=0;i<ce;i++)); do ctx_empty+="─"; done
fi

# ---- 5-hour meter, RESCALED to the cap ----
# U = real 5h % (stdin); B = displayed % on a 0..100 scale where 100 == CAP% of the real window.
rl5h_pct=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
reset5h=$(echo "$input"  | jq -r '.rate_limits.five_hour.resets_at // empty')
reset_fmt=""; [ -n "$reset5h" ] && reset_fmt=$(date -d "@$reset5h" +%H:%M 2>/dev/null)

meter_seg=""
if [ -n "$rl5h_pct" ]; then
    U="$rl5h_pct"
    B=$(awk -v u="$U" -v c="$CAP" 'BEGIN{b=u/c*100; if(b>100)b=100; if(b<0)b=0; printf "%d", int(b+0.5)}')
    over=$(awk -v u="$U" -v c="$CAP" 'BEGIN{print (u>=c)?1:0}')
    width=6
    filled=$(awk -v b="$B" -v w="$width" 'BEGIN{f=int(b*w/100+0.5); if(f>w)f=w; if(f<0)f=0; print f}')
    empty=$((width-filled))
    filled_str=""; empty_str=""
    for ((i=0;i<filled;i++)); do filled_str+="●"; done
    for ((i=0;i<empty;i++));  do empty_str+="○";  done
    if [ "$over" = "1" ]; then
        bar_rgb="$RED"
    else
        bar_rgb=$(awk -v b="$B" -v g="$GREEN" -v a="$PEACH" -v r="$RED" 'BEGIN{if(b>=80)print r; else if(b>=50)print a; else print g}')
    fi
    meter_seg=$(printf '\033[38;2;%sm%s\033[38;2;%sm%s\033[0m \033[38;2;%sm%s%%\033[0m' \
        "$bar_rgb" "$filled_str" "$DIM" "$empty_str" "$bar_rgb" "$B")
    if [ "$over" = "1" ]; then
        meter_seg+=$(printf ' \033[1m\033[38;2;%sm⚠ budget spent — wait for ⟳ %s\033[0m' \
            "$RED" "${reset_fmt:-refresh}")
    fi
else
    meter_seg=$(printf '\033[38;2;%smplan:n/a\033[0m' "$DIM")
fi

# ---- 7-day (week) usage: RESCALED to CAPW, dim %, prefixed by reset-weekday kanji ----
# Same cap logic as the 5h meter, but its "next refresh" is the WEEKLY reset (kanji + time), not ⟳.
wk_pct=$(echo "$input"   | jq -r '.rate_limits.seven_day.used_percentage // empty')
wk_reset=$(echo "$input" | jq -r '.rate_limits.seven_day.resets_at // empty')
if [ -n "$wk_pct" ]; then
    wk_kanji=""; wk_time=""
    if [ -n "$wk_reset" ]; then
        wd=$(date -d "@$wk_reset" +%u 2>/dev/null)
        case "$wd" in 1) wk_kanji="月";; 2) wk_kanji="火";; 3) wk_kanji="水";; 4) wk_kanji="木";; 5) wk_kanji="金";; 6) wk_kanji="土";; 7) wk_kanji="日";; esac
        wk_time=$(date -d "@$wk_reset" +%H:%M 2>/dev/null)
    fi
    Uw="$wk_pct"
    Bw=$(awk -v u="$Uw" -v c="$CAPW" 'BEGIN{b=u/c*100; if(b>100)b=100; if(b<0)b=0; printf "%d", int(b+0.5)}')
    overw=$(awk -v u="$Uw" -v c="$CAPW" 'BEGIN{print (u>=c)?1:0}')
    if [ "$overw" = "1" ]; then wk_rgb="$RED"; else wk_rgb="$GRAY"; fi
    meter_seg+=$(printf ' \033[2m\033[38;2;%sm(%s%s%%)\033[0m' "$wk_rgb" "${wk_kanji:+$wk_kanji }" "$Bw")
    if [ "$overw" = "1" ]; then
        meter_seg+=$(printf ' \033[1m\033[38;2;%sm⚠ weekly spent — wait for %s\033[0m' \
            "$RED" "${wk_kanji:+$wk_kanji }${wk_time:-refresh}")
    fi
fi

# ---- optional RAM / CPU (SHOW_SYS=1) ----
sys_ram=""; sys_cpu=""
if [ "$SHOW_SYS" = "1" ]; then
    mem_total=$(awk '/MemTotal:/{print $2}' /proc/meminfo 2>/dev/null); mem_avail=$(awk '/MemAvailable:/{print $2}' /proc/meminfo 2>/dev/null)
    [ -n "$mem_total" ] && [ -n "$mem_avail" ] && [ "$mem_total" -gt 0 ] && sys_ram=$(awk -v t="$mem_total" -v a="$mem_avail" 'BEGIN{printf "%.0f",(t-a)/t*100}')
    cores=$(nproc 2>/dev/null || echo 1); load1=$(awk '{print $1}' /proc/loadavg 2>/dev/null)
    [ -n "$load1" ] && sys_cpu=$(awk -v l="$load1" -v c="$cores" 'BEGIN{v=(l/c)*100; if(v>100)v=100; printf "%.0f",v}')
fi

# ---- assemble ----
segs=()
[ -n "$model" ]   && segs+=("$(printf '\033[38;2;%sm%s\033[0m' "$BLUE" "$model")")
[ -n "$effort" ]  && segs+=("$(printf '\033[38;2;%smeffort:%s\033[0m' "$GRAY" "$effort")")
[ -n "$ctx_pct" ] && segs+=("$(printf '\033[38;2;%sm%s\033[38;2;%sm%s\033[0m \033[38;2;%sm%s%%\033[0m' "$YELLOW" "$ctx_filled" "$DIM" "$ctx_empty" "$YELLOW" "$(printf '%.0f' "$ctx_pct")")")
[ -n "$meter_seg" ] && segs+=("$meter_seg")
[ -n "$reset_fmt" ] && segs+=("$(printf '\033[38;2;%sm⟳ %s\033[0m' "$TEAL" "$reset_fmt")")
[ -n "$sys_ram" ] && segs+=("$(printf '\033[38;2;%smRAM %s%%\033[0m' "$PEACH" "$sys_ram")")
[ -n "$sys_cpu" ] && segs+=("$(printf '\033[38;2;%smCPU %s%%\033[0m' "$PEACH" "$sys_cpu")")

sep=$(printf '\033[2m\033[38;2;%sm |\033[0m ' "$GRAY")
line1=""
for i in "${!segs[@]}"; do [ "$i" -gt 0 ] && line1+="$sep"; line1+="${segs[$i]}"; done
printf '%s' "$line1"
```

Then make it executable:

```bash
chmod +x ~/.claude/hpc-statusline.sh
```

---

## 2. Register it

Add this to `~/.claude/settings.json` on the HPC node. If the file already exists, **merge** this key
in (don't overwrite the file):

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/hpc-statusline.sh"
  }
}
```

---

## 3. Test it (no live session needed)

Pipe synthetic JSON in and eyeball both states. Paste this whole block:

```bash
R5H=$(date -d '14:10' +%s); RWK=$(date -d 'next friday 14:10' +%s)
blob(){ printf '{"model":{"display_name":"Opus 4.8"},"effort":{"level":"high"},"context_window":{"used_percentage":4},"rate_limits":{"five_hour":{"used_percentage":%s,"resets_at":%s},"seven_day":{"used_percentage":%s,"resets_at":%s}}}' "$1" "$R5H" "$2" "$RWK"; }

echo "under budget:"; blob 10  8 | bash ~/.claude/hpc-statusline.sh; echo
echo "5h over:";      blob 20  8 | bash ~/.claude/hpc-statusline.sh; echo
echo "weekly over:";  blob  5 57 | bash ~/.claude/hpc-statusline.sh; echo
echo "both over:";    blob 66 57 | bash ~/.claude/hpc-statusline.sh; echo
```

Expected output (verified; colors stripped here for readability):

```
under budget: Opus 4.8 | effort:high | ──── 4% | ●●●●○○ 67% (金 53%) | ⟳ 14:10
5h over:      Opus 4.8 | effort:high | ──── 4% | ●●●●●● 100% ⚠ budget spent — wait for ⟳ 14:10 (金 53%) | ⟳ 14:10
weekly over:  Opus 4.8 | effort:high | ──── 4% | ●●○○○○ 33% (金 100%) ⚠ weekly spent — wait for 金 14:10 | ⟳ 14:10
both over:    Opus 4.8 | effort:high | ──── 4% | ●●●●●● 100% ⚠ budget spent — wait for ⟳ 14:10 (金 100%) ⚠ weekly spent — wait for 金 14:10 | ⟳ 14:10
```

Read the rescaling as: at `CAP=15`, real 5h usage of **10 %** fills the bar to **67 %** (10⁄15), and
real **15 %** or more pins it at **100 %** with the warning. Same for the weekly parens at `CAPW=15`.

---

## 4. Tuning

| Want | Do |
|------|----|
| Looser / tighter 5-hour slice | `export CLAUDE_BUDGET_CAP=25` (25 % of the real window = full bar) |
| Looser / tighter weekly slice | `export CLAUDE_BUDGET_CAP_WEEK=25` |
| See node RAM / CPU too | `export SHOW_SYS=1` (appends `RAM NN% | CPU NN%`) |
| No cap, show the real number | set the cap to `100` (bar then tracks the true %) |

Set these in the `command` if you want them baked in, e.g.
`"command": "CLAUDE_BUDGET_CAP=10 bash ~/.claude/hpc-statusline.sh"`.

**Requires** `bash`, `jq`, `awk`, `date` on the node (all standard). If `.rate_limits` is absent from
the stdin JSON (older CLI, or a harness that doesn't send it), the meter degrades to `plan:n/a`
rather than breaking.
