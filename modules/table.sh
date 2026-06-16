#!/bin/bash
# Thugh-TUI Framework: ASCII Table Module
# Description: Renders dynamic, responsive tables using Unicode borders.
# Dependencies: colors.sh

THUGH_TBL_BORDER="${T_CYAN}"
THUGH_TBL_TEXT="${T_WHITE}"

# Helper Function: Prints a specific character N times
_thugh_print_chars() {
    local char="$1"
    local count="$2"
    local str=""
    local i # BUGFIX: Isolate the loop variable to prevent namespace collision
    for ((i=0; i<count; i++)); do
        str="${str}${char}"
    done
    echo -n "$str"
}

# Function: Draws the top border of the table
thugh_table_top() {
    local widths=(${1//,/ })
    local count=${#widths[@]}
    local col
    
    echo -n -e "${THUGH_TBL_BORDER}┌"
    for ((col=0; col<count; col++)); do
        _thugh_print_chars "─" "$((widths[col] + 2))"
        if [[ $col -lt $((count - 1)) ]]; then echo -n "┬"; fi
    done
    echo -e "┐${T_RESET}"
}

# Function: Draws the middle separator of the table
thugh_table_mid() {
    local widths=(${1//,/ })
    local count=${#widths[@]}
    local col
    
    echo -n -e "${THUGH_TBL_BORDER}├"
    for ((col=0; col<count; col++)); do
        _thugh_print_chars "─" "$((widths[col] + 2))"
        if [[ $col -lt $((count - 1)) ]]; then echo -n "┼"; fi
    done
    echo -e "┤${T_RESET}"
}

# Function: Draws the bottom border of the table
thugh_table_bot() {
    local widths=(${1//,/ })
    local count=${#widths[@]}
    local col
    
    echo -n -e "${THUGH_TBL_BORDER}└"
    for ((col=0; col<count; col++)); do
        _thugh_print_chars "─" "$((widths[col] + 2))"
        if [[ $col -lt $((count - 1)) ]]; then echo -n "┴"; fi
    done
    echo -e "┘${T_RESET}"
}

# Function: Injects a data row into the table
thugh_table_row() {
    local widths_str="$1"
    shift
    local values=("$@")
    
    # Robust splitting method without relying on IFS and read commands
    local widths=(${widths_str//,/ })
    local count=${#widths[@]}
    local col
    
    echo -n -e "${THUGH_TBL_BORDER}│${T_RESET}"
    
    for ((col=0; col<count; col++)); do
        local w="${widths[col]}"
        local val="${values[col]:-}"
        local val_len=${#val}
        
        # Calculate padding: P = W - L
        local pad_len=$((w - val_len))
        
        # Truncate text if it exceeds column width
        if [[ $pad_len -lt 0 ]]; then
            val="${val:0:$((w-3))}..."
            pad_len=0
        fi
        
        echo -n -e " ${THUGH_TBL_TEXT}${val}${T_RESET} "
        _thugh_print_chars " " "$pad_len"
        echo -n -e "${THUGH_TBL_BORDER}│${T_RESET}"
    done
    echo ""
}
