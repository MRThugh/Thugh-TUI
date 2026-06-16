#!/bin/bash
# Thugh-TUI: Progress Bar Module (Scope Safe & Unicode Ready)
# Architected by MR.Thugh

thugh_progress_bar() {
    local current=$1
    local total=$2
    local text="${3:-Processing...}"
    local bar_width=40

    # Math calculations
    local percentage=$(( (current * 100) / total ))
    local filled_len=$(( (percentage * bar_width) / 100 ))
    local empty_len=$(( bar_width - filled_len ))

    local filled_bar=""
    local empty_bar=""
    
    # Using 'j' and 'local' to prevent scope clash with parent scripts!
    local j
    for (( j=0; j<filled_len; j++ )); do
        filled_bar="${filled_bar}█"
    done
    
    for (( j=0; j<empty_len; j++ )); do
        empty_bar="${empty_bar}░"
    done

    # Hide cursor
    echo -e -n "\033[?25l"

    # Print the progress bar
    # \r brings cursor to start, \033[K clears the line to prevent ghost characters
    printf "\r\033[K${T_CYAN}%-15s ${T_GREEN}[%s${T_DARK_GRAY}%s${T_GREEN}] ${T_YELLOW}%3d%%${T_RESET}" "$text" "$filled_bar" "$empty_bar" "$percentage"

    # If it reaches 100%, print a newline and show cursor
    if [ "$current" -eq "$total" ]; then
        echo -e "\n\033[?25h"
    fi
}
