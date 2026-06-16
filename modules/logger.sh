#!/bin/bash
# Thugh-TUI Framework: Logger Module
# Purpose: Provides standardized, color-coded output functions for CLI tools.

# Prints informational messages (Cyan)
thugh_info() {
    echo -e "${T_CYAN}[i] INFO:${T_RESET} $1"
}

# Prints success messages (Green)
thugh_success() {
    echo -e "${T_GREEN}[✔] SUCCESS:${T_RESET} $1"
}

# Prints warning messages (Yellow)
thugh_warn() {
    echo -e "${T_YELLOW}[!] WARNING:${T_RESET} $1"
}

# Prints error messages (Red)
thugh_error() {
    echo -e "${T_RED}[✖] ERROR:${T_RESET} $1"
}
