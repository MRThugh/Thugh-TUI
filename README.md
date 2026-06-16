# Thugh-TUI

![Thugh-TUI Logo](assets/thugh-logo.png)

**A lightweight, beautiful, and powerful Terminal User Interface framework for Bash.**

Built with love by [MR.Thugh](https://github.com/MRThugh) during tough times.

---

## ✨ Features

- **Modern UI Components**: Interactive menus, checkboxes, modals, tables, progress bars
- **Beautiful ASCII Art & Unicode Borders**
- **Colorful & Consistent Logging**
- **Spinner Animations**
- **Screen Buffer Management** (clean alternate screen)
- **Input Forms** (text + secure password)
- **Fully Keyboard Driven** (Arrow keys, Space, Enter)
- **Lightweight & Dependency-free** (Pure Bash + `tput`)
- **Scope-safe & Production Ready**

Perfect for CLI tools, installers, configuration wizards, dashboards, and more.

---

## 📦 Installation

```bash
# Clone the repository
git clone https://github.com/MRThugh/thugh-tui.git
cd thugh-tui

# Make core script executable
chmod +x thugh-tui/core/init.sh
```

Then source the initializer in your script:

```bash
#!/bin/bash
source "/path/to/thugh-tui/thugh-tui/core/init.sh"
```

---

## 🚀 Quick Start

```bash
#!/bin/bash
source "thugh-tui/core/init.sh"

thugh_print_logo

thugh_info "Welcome to Thugh-TUI!"

# Example: Interactive Menu
thugh_interactive_menu "What would you like to do?" \
    "Install Something" \
    "Configure Settings" \
    "Exit"

case $THUGH_MENU_INDEX in
    0) echo "Installing...";;
    1) echo "Opening settings...";;
    2) exit 0;;
esac
```

---

## 📖 Components & Usage

### 1. Logo
```bash
thugh_print_logo
```

### 2. Logging
```bash
thugh_info "This is an info message"
thugh_success "Operation completed!"
thugh_warn "Be careful..."
thugh_error "Something went wrong!"
```

### 3. Interactive Menu
```bash
thugh_interactive_menu "Select an option:" "Option A" "Option B" "Option C"
echo "You selected: $THUGH_MENU_VALUE (index: $THUGH_MENU_INDEX)"
```

### 4. Checkbox (Multi-select)
```bash
thugh_checkbox "Choose features:" "Docker" "Nginx" "PostgreSQL" "Redis"
echo "Selected: $THUGH_CHECKBOX_VALUES"
echo "Indices: $THUGH_CHECKBOX_INDICES"
```

### 5. Progress Bar
```bash
for i in {1..100}; do
    thugh_progress_bar $i 100 "Installing packages"
    sleep 0.03
done
```

### 6. Input Forms
```bash
thugh_input_text "Enter your username:" username
thugh_input_password "Enter password:" password
```

### 7. Table
```bash
thugh_table_top "20,15,25"
thugh_table_row "20,15,25" "Service" "Status" "Uptime"
thugh_table_mid "20,15,25"
thugh_table_row "20,15,25" "nginx" "✅ Running" "45 days"
thugh_table_bot "20,15,25"
```

### 8. Modal Confirmation
```bash
if thugh_modal_confirm "Warning" "Are you sure you want to delete this?"; then
    echo "Confirmed!"
else
    echo "Cancelled."
fi
```

### 9. Box
```bash
thugh_draw_box "Hello, World!" "$T_GREEN"
```

### 10. Screen Management
```bash
thugh_screen_init     # Enter clean TUI mode
# ... your UI code ...
thugh_screen_restore  # Exit cleanly
```

### 11. Spinner
```bash
(sleep 5) &   # some long running command
thugh_start_spinner $! "Processing data..."
```

---

## 🎨 Color Palette

All colors are available as readonly variables:

- `$T_RED`, `$T_GREEN`, `$T_YELLOW`, `$T_BLUE`, `$T_CYAN`
- `$T_BOLD`, `$T_RESET`

---

## 📁 Project Structure

```
thugh-tui/
├── core/
│   └── init.sh
├── modules/
│   ├── colors.sh
│   ├── logger.sh
│   ├── menu.sh
│   ├── checkbox.sh
│   ├── table.sh
│   ├── progress.sh
│   ├── input.sh
│   ├── box.sh
│   ├── screen.sh
│   ├── modal.sh
│   └── spinner.sh
├── assets/
│   └── ascii_art.sh
└── README.md
```

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

Feel free to submit a Pull Request on [GitHub](https://github.com/MRThugh/thugh-tui).

---

## 📜 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## ❤️ Author

**MR.Thugh**  
Built during the Iran-US tensions (2026) — because even in war, beautiful code must be written.

[![GitHub](https://img.shields.io/badge/GitHub-MRThugh-181717?style=for-the-badge&logo=github)](https://github.com/MRThugh)

---

**Made with ❤️ and 🔥 for the Bash community.**
