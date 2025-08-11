#!/usr/bin/env bash
# ========================================================================
# Real-Time Connection Monitor
# Description: Monitors active network connections in real time and 
#              highlights unusual or suspicious activity.
# Author: Lucas Furno
# ========================================================================

set -euo pipefail

# ===== Colors =====
bold=$(tput bold || true)
reset=$(tput sgr0 || true)
green=$(tput setaf 2 || true)
yellow=$(tput setaf 3 || true)
red=$(tput setaf 1 || true)

# ===== Check dependencies =====
for cmd in ss grep awk date; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "${red}[ERROR]${reset} Command '$cmd' is required but not found."
        exit 1
    fi
done

echo "${bold}[*] Starting real-time connection monitor...${reset}"
echo "Press CTRL+C to stop."
echo "==================================================="

# ===== Monitor loop =====
while true; do
    clear
    echo "${bold}$(date '+%Y-%m-%d %H:%M:%S') - Active Connections${reset}"
    echo "==================================================="
    
    # Show established connections excluding localhost
    ss -tuna | grep ESTAB | grep -v "127.0.0.1" | grep -v "::1" | awk '
    BEGIN {
        printf "%-25s %-25s %-10s\n", "Local Address", "Remote Address", "State"
        print "-------------------------------------------------------------------"
    }
    {
        printf "%-25s %-25s %-10s\n", $4, $5, $1
    }'
    
    sleep 3
done
