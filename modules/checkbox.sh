#!/bin/bash
# Thugh-TUI Framework: Interactive Checkbox Module
# Description: Multi-select interactive menu using Space to toggle and Enter to confirm.
# Dependencies: colors.sh

# Global variables to store the final output
THUGH_CHECKBOX_INDICES=""
THUGH_CHECKBOX_VALUES=""

# Function: Renders a multi-select interactive checkbox menu
# Usage: thugh_checkbox "Prompt Text" "Option 1" "Option 2" "Option 3"
thugh_checkbox() {
    local prompt="$1"
    shift
    local options=("$@")
    local count=${#options[@]}
    local hovered=0
    local selected=()
    local i

    # Initialize all states to 0 (unselected)
    for ((i=0; i<count; i++)); do
        selected[$i]=0
    done

    # Print the prompt and reserve lines for the menu
    echo -e "${T_CYAN}${prompt}${T_RESET}"
    for ((i=0; i<count; i++)); do
        echo ""
    done

    # Hide the terminal cursor for a cleaner UI
    tput civis

    while true; do
        # Move the cursor up by N lines to redraw the options
        echo -en "\e[${count}A"

        for ((i=0; i<count; i++)); do
            # Clear the entire current line to prevent ghost characters
            echo -en "\e[2K\r"

            local prefix="  "
            local box="[ ]"
            local text_color="${T_WHITE}"

            # Check if the current item is selected
            if [[ ${selected[$i]} -eq 1 ]]; then
                box="[${T_GREEN}x${T_WHITE}]"
            fi

            # Check if the current item is hovered by the user
            if [[ $i -eq $hovered ]]; then
                prefix="${T_CYAN}❯${T_RESET} "
                text_color="${T_CYAN}"
            fi

            # Render the row
            echo -e "${prefix}${box} ${text_color}${options[$i]}${T_RESET}"
        done

        # BUGFIX: Temporarily clear IFS so Space character is not stripped
        IFS= read -rsn1 key

        if [[ "$key" == $'\e' ]]; then
            # Read the rest of the escape sequence for arrow keys
            read -rsn2 -t 0.1 key2
            if [[ "$key2" == "[A" ]]; then
                # Up arrow logic: $Hovered = \max(0, Hovered - 1)$
                if [[ $hovered -gt 0 ]]; then
                    ((hovered--))
                fi
            elif [[ "$key2" == "[B" ]]; then
                # Down arrow logic: $Hovered = \min(N - 1, Hovered + 1)$
                if [[ $hovered -lt $((count - 1)) ]]; then
                    ((hovered++))
                fi
            fi
        elif [[ "$key" == " " ]]; then
            # Spacebar logic: Toggle state $1 \rightarrow 0$ or $0 \rightarrow 1$
            if [[ ${selected[$hovered]} -eq 0 ]]; then
                selected[$hovered]=1
            else
                selected[$hovered]=0
            fi
        elif [[ "$key" == "" ]]; then
            # Enter key logic: Break the loop
            break
        fi
    done

    # Restore the terminal cursor visibility
    tput cnorm

    # Compile the final results into comma-separated strings
    THUGH_CHECKBOX_INDICES=""
    THUGH_CHECKBOX_VALUES=""
    for ((i=0; i<count; i++)); do
        if [[ ${selected[$i]} -eq 1 ]]; then
            THUGH_CHECKBOX_INDICES="${THUGH_CHECKBOX_INDICES}${i},"
            THUGH_CHECKBOX_VALUES="${THUGH_CHECKBOX_VALUES}${options[$i]},"
        fi
    done

    # Strip the trailing commas
    THUGH_CHECKBOX_INDICES="${THUGH_CHECKBOX_INDICES%,}"
    THUGH_CHECKBOX_VALUES="${THUGH_CHECKBOX_VALUES%,}"
}
