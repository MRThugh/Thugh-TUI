#!/bin/bash
# Thugh-TUI: Interactive Menu Module
# Architected by MR.Thugh

thugh_interactive_menu() {
    local prompt="$1"
    shift
    local options=("$@")
    local selected=0
    local key=""
    
    # Hide cursor
    echo -e "\033[?25l"
    
    while true; do
        # Print Question
        echo -e "${T_BOLD}${T_CYAN}[?] ${prompt}${T_RESET}"
        
        # Print Options
        for i in "${!options[@]}"; do
            if [ $i -eq $selected ]; then
                # Highlight selected option
                echo -e "  ${T_BOLD}${T_GREEN}❯ ${options[$i]}${T_RESET}"
            else
                # Normal option
                echo -e "    ${options[$i]}"
            fi
        done
        
        # Read exactly 1 character quietly
        read -rsn1 key
        if [[ $key == $'\033' ]]; then
            read -rsn2 key # Read the rest of the escape sequence
            if [[ $key == "[A" ]]; then # Up Arrow
                ((selected--))
                [ $selected -lt 0 ] && selected=$((${#options[@]} - 1))
            elif [[ $key == "[B" ]]; then # Down Arrow
                ((selected++))
                [ $selected -ge ${#options[@]} ] && selected=0
            fi
        elif [[ $key == "" ]]; then # Enter key
            break
        fi
        
        # Move cursor UP to redraw the menu in the same place
        echo -en "\033[$(( ${#options[@]} + 1 ))A"
    done
    
    # Show cursor again
    echo -e "\033[?25h"
    
    # Export the selected index and value
    THUGH_MENU_INDEX=$selected
    THUGH_MENU_VALUE="${options[$selected]}"
}
