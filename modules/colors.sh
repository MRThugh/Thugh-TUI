#!/bin/bash
# Thugh-TUI Framework: Colors Module
# Purpose: Define ANSI color constants for terminal UI.
# Note: Using 'readonly' to prevent accidental overrides during runtime.

readonly T_RESET='\033[0m'
readonly T_BOLD='\033[1m'

# Standard Foreground Colors
readonly T_RED='\033[0;31m'
readonly T_GREEN='\033[0;32m'
readonly T_YELLOW='\033[0;33m'
readonly T_BLUE='\033[0;34m'
readonly T_CYAN='\033[0;36m'
