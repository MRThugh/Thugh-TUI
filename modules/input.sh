#!/bin/bash
# Thugh-TUI: Interactive Input Forms Module
# Architected by MR.Thugh

# 1. Standard Text Input Function
thugh_input_text() {
    local prompt_text="$1"
    local return_var="$2" # Variable name to store the result
    
    # Render the UI prompt
    echo -e -n "${T_CYAN} ❯ ${T_WHITE}${prompt_text} ${T_DARK_GRAY}» ${T_RESET}"
    
    # Read user input into the specified variable
    read -r $return_var
}

# 2. Secure/Password Input Function
thugh_input_password() {
    local prompt_text="$1"
    local return_var="$2"
    
    # Render the secure UI prompt (Red for security context)
    echo -e -n "${T_RED}  ${T_WHITE}${prompt_text} ${T_DARK_GRAY}» ${T_RESET}"
    
    # Use -s flag to hide typed characters (Silent Mode)
    read -r -s $return_var
    
    # Print a newline since -s hides the Enter key press
    echo "" 
}
