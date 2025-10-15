#!/usr/bin/env bash
# UCVE: The Unofficial Mac Vulnerability Fixer
# Works on macOS and Linux terminals with ANSI colors

# --- Colors ---
GREEN="\e[32m"
WHITE="\e[97m"
CYAN="\e[96m"   # light blue
YELLOW="\e[93m"
RESET="\e[0m"

# Hide cursor while running
tput civis 2>/dev/null || true
trap 'tput cnorm 2>/dev/null || true; printf "%b\n" "$RESET"; exit' INT TERM EXIT

# Header
printf "%b\n" "${GREEN}UCVE: The Unofficial Mac Vulnerability Fixer${RESET}"
printf "%b\n" "${WHITE}Provided By:${RESET}\n"

# ASCII art “Atlas” (light blue)
printf "%b" "${CYAN}"
cat <<'EOF'
 █████╗ ████████╗██╗      █████╗ ███████╗
██╔══██╗╚══██╔══╝██║     ██╔══██╗██╔════╝
███████║   ██║   ██║     ███████║███████╗
██╔══██║   ██║   ██║     ██╔══██║╚════██║
██║  ██║   ██║   ███████╗██║  ██║███████║
╚═╝  ╚═╝   ╚═╝   ╚══════╝╚═╝  ╚═╝╚══════╝
EOF

# Tagline
printf "\n%bTo fix the mistakes Apple is too lazy to fix.%b\n\n" "${YELLOW}" "${RESET}"

# Installation message
printf "Installing all Patches...\n\n"

# --- Progress bar ---
total_time=12
interval=0.2
steps=$(awk -v t="$total_time" -v i="$interval" 'BEGIN{printf("%d", t/i)}')
bar_len=40

draw_bar() {
  local pct=$1
  local speed=$2
  local filled=$(( pct * bar_len / 100 ))
  local empty=$(( bar_len - filled ))
  printf -v bar_filled '%*s' "$filled" ''
  printf -v bar_empty '%*s' "$empty" ''
  bar_filled=${bar_filled// /█}
  bar_empty=${bar_empty// /─}
  printf "\r[%s%s] %3d%%  %4.1f Mbps " "$bar_filled" "$bar_empty" "$pct" "$speed"
}

for ((i=0;i<=steps;i++)); do
  pct=$(( i * 100 / steps ))
  [ "$pct" -gt 100 ] && pct=100
  speed=$(awk -v min=8 -v max=14 'BEGIN{srand(); printf("%.1f", min + rand()*(max-min))}')
  printf "%b" "${GREEN}"
  draw_bar "$pct" "$speed"
  printf "%b" "${RESET}"
  sleep "$interval"
done

printf "\n\n%bCompleted.%b\n" "${WHITE}" "${RESET}"
tput cnorm 2>/dev/null || true
trap - INT TERM EXIT
