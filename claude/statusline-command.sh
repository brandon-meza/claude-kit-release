#!/bin/bash
# Catppuccin Mocha theme (truecolor).
# Line 1: model | effort | ctx | usage dot meter (weekly) | reset ; Line 2: prompt
# Usage window: prefers rate_limits.seven_day; falls back to five_hour / spend_limit if the
# API drops it. As of CC 2.1.316 on Ultra, only seven_day is sent (five_hour is gone).
input=$(cat)
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd')
user=$(whoami); host=$(hostname -s)

ws="${STATUSLINE_WORKSPACE:-}"   # optional: a root to shorten to "--/" in the prompt
if [[ -n "$ws" && "$cwd" == "$ws"/* ]]; then
    base="--/${cwd#"$ws"/}"
    path=$(echo "$base" | awk -F/ '{if(NF>3) print "--/.../" $(NF-2) "/" $(NF-1) "/" $NF; else print $0}')
else
    path=$(echo "${cwd/#$HOME/~}" | awk -F/ '{if(NF>3) print ".../" $(NF-2) "/" $(NF-1) "/" $NF; else print $0}')
fi

model=$(echo "$input" | jq -r '.model.display_name // empty')
effort=$(echo "$input" | jq -r '.effort.level // empty')

# --- theme role colors: sourced from termtheme (Catppuccin Mocha as fallback) ---
[ -f "$HOME/.config/termtheme/current.env" ] && . "$HOME/.config/termtheme/current.env"
BLUE="${TH_BLUE:-137;180;250}"; DBLUE="${TH_DBLUE:-108;142;224}"; GRAY="${TH_GRAY:-108;112;134}"; DIM="${TH_DIM:-69;71;90}"
TEAL="${TH_TEAL:-148;226;213}"; GREEN="${TH_GREEN:-166;227;161}"; PEACH="${TH_PEACH:-250;179;135}"; RED="${TH_RED:-243;139;168}"; YELLOW="${TH_YELLOW:-249;226;175}"

# --- session context: thin line, fixed yellow ---
ctx_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
ctx_filled=""; ctx_empty=""
if [ -n "$ctx_pct" ]; then
    cw=4
    cf=$(awk -v p="$ctx_pct" -v w="$cw" 'BEGIN{f=int(p*w/100+0.5); if(f>w)f=w; if(f<0)f=0; print f}')
    ce=$((cw-cf))
    for ((i=0;i<cf;i++)); do ctx_filled+="━"; done
    for ((i=0;i<ce;i++)); do ctx_empty+="─"; done
fi

# --- usage window: pick the first window the API actually sent ---
rl_pct=""; rl_reset=""; rl_kind=""
for w in seven_day five_hour spend_limit; do
    p=$(echo "$input" | jq -r --arg w "$w" '.rate_limits[$w].used_percentage // empty')
    if [ -n "$p" ]; then
        rl_pct="$p"
        rl_reset=$(echo "$input" | jq -r --arg w "$w" '.rate_limits[$w].resets_at // empty')
        rl_kind="$w"
        break
    fi
done

# --- usage: 6-dot meter, colour-coded by level ---
filled_str=""; empty_str=""; bar_rgb="$GREEN"
if [ -n "$rl_pct" ]; then
    width=6
    filled=$(awk -v p="$rl_pct" -v w="$width" 'BEGIN{f=int(p*w/100+0.5); if(f>w)f=w; if(f<0)f=0; print f}')
    empty=$((width-filled))
    for ((i=0;i<filled;i++)); do filled_str+="●"; done
    for ((i=0;i<empty;i++)); do empty_str+="○"; done
    bar_rgb=$(awk -v p="$rl_pct" -v g="$GREEN" -v a="$PEACH" -v r="$RED" 'BEGIN{if(p>=80) print r; else if(p>=50) print a; else print g}')
fi

# --- reset: weekday kanji + HH:MM for the weekly window; HH:MM for a same-day window ---
reset_fmt=""
if [ -n "$rl_reset" ] && [ "$rl_reset" != "null" ]; then
    hhmm=$(date -d "@$rl_reset" +%H:%M 2>/dev/null)
    if [ "$rl_kind" = "five_hour" ]; then
        reset_fmt="$hhmm"
    else
        wd=$(date -d "@$rl_reset" +%u 2>/dev/null); k=""
        case "$wd" in 1) k="月";; 2) k="火";; 3) k="水";; 4) k="木";; 5) k="金";; 6) k="土";; 7) k="日";; esac
        reset_fmt="${k:+$k }$hhmm"
    fi
fi

# --- usage meter segment, prefixed by the window it describes ---
meter_seg=""
if [ -n "$rl_pct" ]; then
    case "$rl_kind" in seven_day) lbl="週";; five_hour) lbl="5h";; spend_limit) lbl="\$";; *) lbl="";; esac
    meter_seg=$(printf '\033[2m\033[38;2;%sm%s\033[0m \033[38;2;%sm%s\033[38;2;%sm%s\033[0m \033[38;2;%sm%s%%\033[0m' \
        "$GRAY" "$lbl" "$bar_rgb" "$filled_str" "$DIM" "$empty_str" "$bar_rgb" "$(printf '%.0f' "$rl_pct")")
fi

segs=()
[ -n "$model" ]  && segs+=("$(printf '\033[38;2;%sm%s\033[0m' "$BLUE" "$model")")
[ -n "$effort" ] && segs+=("$(printf '\033[38;2;%smeffort:%s\033[0m' "$GRAY" "$effort")")
[ -n "$ctx_pct" ] && segs+=("$(printf '\033[38;2;%sm%s\033[38;2;%sm%s\033[0m \033[38;2;%sm%s%%\033[0m' "$YELLOW" "$ctx_filled" "$DIM" "$ctx_empty" "$YELLOW" "$(printf '%.0f' "$ctx_pct")")")
[ -n "$meter_seg" ] && segs+=("$meter_seg")
[ -n "$reset_fmt" ] && segs+=("$(printf '\033[38;2;%sm⟳ %s\033[0m' "$TEAL" "$reset_fmt")")

sep=$(printf '\033[2m\033[38;2;%sm |\033[0m ' "$GRAY")
line1=""
for i in "${!segs[@]}"; do [ "$i" -gt 0 ] && line1+="$sep"; line1+="${segs[$i]}"; done

# prompt (bold): blue user · darker-blue @ · blue host · gray : · red path
prompt=$(printf '\033[1m\033[38;2;%sm%s\033[38;2;%sm@\033[38;2;%sm%s\033[38;2;%sm:\033[38;2;%sm%s\033[0m' \
    "$BLUE" "$user" "$DBLUE" "$BLUE" "$host" "$GRAY" "$RED" "$path")

# info line on top, prompt below
printf '%s\n%s' "$line1" "$prompt"
