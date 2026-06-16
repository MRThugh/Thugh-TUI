#!/bin/bash
# Thugh-TUI: Modal & Pop-up Module
# Architected by MR.Thugh
# Description: Renders a centered modal dialog with Y/N confirmation

thugh_modal_confirm() {
    local title="$1"
    local message="$2"
    
    # Get current terminal dimensions
    local term_lines=$(tput lines)
    local term_cols=$(tput cols)
    
    # Define modal dimensions
    local box_width=52
    local box_height=7
    
    # Calculate coordinates for absolute center placement
    local start_row=$(( (term_lines - box_height) / 2 ))
    local start_col=$(( (term_cols - box_width) / 2 ))
    
    # Modal specific color palette (White text on Dark Blue background)
    local M_BG="\033[44m"
    local M_FG="\033[1;37m"
    local M_RST="\033[0m"
    
    # Box drawing characters (Unicode borders)
    local top_border="╭──────────────────────────────────────────────────╮"
    local empty_line="│                                                  │"
    local bot_border="╰──────────────────────────────────────────────────╯"

    # Render modal using absolute positioning (\033[Y;XH)
    printf "\033[%d;%dH${M_BG}${M_FG}%s${M_RST}\n" "$start_row" "$start_col" "$top_border"
    printf "\033[%d;%dH${M_BG}${M_FG}%s${M_RST}\n" "$((start_row + 1))" "$start_col" "│ %-48s │" " $title"
    printf "\033[%d;%dH${M_BG}${M_FG}%s${M_RST}\n" "$((start_row + 2))" "$start_col" "│ ──────────────────────────────────────────────── │"
    printf "\033[%d;%dH${M_BG}${M_FG}%s${M_RST}\n" "$((start_row + 3))" "$start_col" "│ %-48s │" " $message"
    printf "\033[%d;%dH${M_BG}${M_FG}%s${M_RST}\n" "$((start_row + 4))" "$start_col" "$empty_line"
    printf "\033[%d;%dH${M_BG}${M_FG}%s${M_RST}\n" "$((start_row + 5))" "$start_col" "│             [Y] Yes          [N] No              │"
    printf "\033[%d;%dH${M_BG}${M_FG}%s${M_RST}\n" "$((start_row + 6))" "$start_col" "$bot_border"

    # Await user input silently (1 character, no Enter key required)
    local choice
    while true; do
        read -s -n 1 choice
        case "$choice" in
            y|Y) return 0 ;; # Return success status
            n|N) return 1 ;; # Return failure status
        esac
    done
}
