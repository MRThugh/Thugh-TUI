#!/bin/bash
# Thugh-TUI: UI Box Module
# Architected by MR.Thugh

thugh_draw_box() {
    local text="$1"
    local color="${2:-$T_CYAN}" # Default color is Cyan
    local text_length=${#text}
    
    # Calculate box width: text length + padding (2 spaces on each side)
    local width=$(( text_length + 4 ))
    
    local top_border="╭"
    local bottom_border="╰"
    
    # Generate horizontal lines based on width
    for (( i=0; i<width; i++ )); do
        top_border="${top_border}─"
        bottom_border="${bottom_border}─"
    done
    
    top_border="${top_border}╮"
    bottom_border="${bottom_border}╯"
    
    # Print the box
    echo -e "${T_BOLD}${color}${top_border}${T_RESET}"
    echo -e "${T_BOLD}${color}│  ${T_RESET}${text}${T_BOLD}${color}  │${T_RESET}"
    echo -e "${T_BOLD}${color}${bottom_border}${T_RESET}"
}
