#!/bin/bash
# Thugh-TUI Framework: Spinner & Animation Module

thugh_start_spinner() {
    local pid=$1
    local msg=$2
    
    # Array of frames for the spinner animation
    local frames=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
    
    # Loop while the background process is running
    while kill -0 $pid 2>/dev/null; do
        for frame in "${frames[@]}"; do
            echo -ne "\r${T_CYAN}[${T_YELLOW}${frame}${T_CYAN}] ${msg}${T_RESET}"
            sleep 0.1
        done
    done
    
    # Clear the line after completion
    echo -ne "\r\033[K"
}
