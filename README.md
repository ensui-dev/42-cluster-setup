# 42 Cluster Setup (42 Lisboa)

Personal dotfiles, keyboard remaps, and CLI utilities configured for **42 Lisboa** cluster machines (Apple T2 Intel iMacs running Ubuntu X11) without requiring `sudo`.

---

## Repository Contents

* **`zshrc`**: Shell environment, PATH exports (`~/.local/bin`), 42 header variables (`USER` and `MAIL`), native X11 Zed alias, `space`/`zclean` aliases, automatic `Xmodmap` loading, and silent background Zed log cleanup.
* **`Xmodmap`**: Remaps the Apple Magic Keyboard top-row media keys (`F1`, `F2`, `F7`-`F12`) to standard function keys without holding `Fn`.
* **`gitignore_global`**: Global Git ignore file configured via `core.excludesfile` to prevent `.clangd` and `.zed/` from polluting evaluation repositories.
* **`install.sh`**: Deploys all configuration files and installs executable CLI scripts into `~/.local/bin/`.
* **`bin/`**: Custom CLI utilities for 42 projects and quota management.

---

## CLI Utilities (`bin/`)

| Command | Alias | Description |
| :--- | :--- | :--- |
| `42readme [-f] [peer...]` | - | Generates a 42-compliant `README.md` template, auto-detecting `NAME` from `Makefile` and adapting sections for `.a` libraries vs. executables. |
| `42space` | `space` | Displays home directory quota usage (`df -h ~`), the top 15 largest directories/files, and sizes of safe-to-clear caches. |
| `42clangd` | - | Creates a `.clangd` file in the current directory with `-Wall -Wextra -Werror` and common include paths (`includes/`, `include/`, `inc/`, `.`). |

*(Run any command with `-h` or `--help` for full usage details).*

---

## Quick Installation

```bash
git clone git@github.com:ensui-dev/42-cluster-setup.git ~/repos/42-cluster-setup
cd ~/repos/42-cluster-setup
./install.sh
source ~/.zshrc
```
