#!/bin/bash
# Thugh-TUI Framework: Screen & Cursor Management Module
# Description: Handles alternate screen buffers, cursor positioning (X,Y), and graceful exits.

# Function: Initializes the alternate screen buffer and hides the cursor
thugh_screen_init() {
    tput smcup  # Save current terminal screen (Alternate Buffer)
    tput clear  # Clear the new screen
    tput civis  # Hide the cursor for smooth rendering
}

# Function: Restores the original terminal screen and shows the cursor
thugh_screen_restore() {
    tput cnorm  # Show the cursor
    tput rmcup  # Restore original terminal screen
}

# Function: Moves the cursor to specific Cartesian coordinates $(Row, Col)$
# Usage: thugh_cursor_move Y X (Row Column)
thugh_cursor_move() {
    local row="$1"
    local col="$2"
    tput cup "$row" "$col"
}

# Function: Clears from the current cursor position to the end of the line
thugh_clear_line() {
    echo -en "\e[K"
}
