#!/bin/bash
# Thugh-TUI Framework: Core Initializer

THUGH_CORE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
THUGH_ROOT_DIR="$(dirname "$THUGH_CORE_DIR")"

# Loading Modules
source "${THUGH_ROOT_DIR}/modules/colors.sh"
source "${THUGH_ROOT_DIR}/modules/logger.sh"
source "${THUGH_ROOT_DIR}/modules/spinner.sh"
source "$THUGH_CORE_DIR/../modules/menu.sh"
source "$THUGH_CORE_DIR/../modules/box.sh"
source "$THUGH_CORE_DIR/../modules/progress.sh"
source "$THUGH_CORE_DIR/../modules/input.sh"
source "$THUGH_CORE_DIR/../modules/table.sh"
source "$THUGH_CORE_DIR/../modules/checkbox.sh"
source "$THUGH_CORE_DIR/../modules/screen.sh"
source "$THUGH_CORE_DIR/../modules/modal.sh"

# Loading Assets
source "${THUGH_ROOT_DIR}/assets/ascii_art.sh"
