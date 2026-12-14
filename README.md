# 42 Cluster Setup (42 Lisboa)

Personal dotfiles, hardware-aware keyboard/GPU configs, and CLI utilities for **42 Lisboa** cluster machines (Apple T2 Intel iMacs in Cluster 1 and Dell PCs in Cluster 2) without requiring `sudo`.

---

## Repository Contents

* **`zshrc`**: Shell environment, PATH exports (`~/.local/bin`), 42 header variables (`USER` and `MAIL`), `space`/`zclean`/`sync42` aliases, deduplicated shared history, hardware auto-detection (`42hw-detect`), and silent background Zed log cleanup.
* **`Xmodmap`**: Remaps the Apple Magic Keyboard top-row media keys (`F1`, `F2`, `F7`-`F12`) to standard function keys without holding `Fn` (applied automatically only on Apple hardware).
* **`gitconfig` & `gitignore_global`**: Git identity, default branch settings, and global ignore rules for `.clangd` and `.zed/`.
* **`ssh_config`**: SSH host configuration (`~/.ssh/config`) with Vogsphere `accept-new` host key handling.
* **`gnome-dconf.ini`**: Exported GNOME desktop preferences and keyboard shortcuts.
* **`install.sh`**: Deploys all configuration files, loads GNOME settings, and installs executable CLI scripts into `~/.local/bin/`.
* **`bin/`**: Custom CLI utilities for 42 projects, peer evaluations, debugging, and quota management.

---

## CLI Utilities (`bin/`)

| Command | Alias | Description |
| :--- | :--- | :--- |
| `42hw-detect` | - | Detects Apple iMac vs. Dell PC via `/sys/class/dmi/id/sys_vendor` and applies `Xmodmap` + Zed software OpenGL flags only on Apple hardware. |
| `42new <name> [--lib]` | - | Scaffolds a new Norm-compliant C project (`srcs/`, `includes/`, no-relink `Makefile`, `.clangd`, `README.md`, `git init`). |
| `42eval <url>` | - | Clones a peer evaluation repo into `/tmp` (0 MB home quota), runs `norminette`, inspects `Makefile`, and opens it in Zed. |
| `42check` | - | 8-point pre-evaluation check: `norminette`, `Makefile` rules, `make re` + relink check, global variables (`nm`), external symbols (`nm -u`), `make fclean`, `README.md`, and `git status`. |
| `42readme [-f] [peer...]` | - | Generates a 42-compliant `README.md` template, auto-detecting `NAME` from `Makefile` and adapting sections for `.a` libraries vs. executables. |
| `42val <bin> [args...]` | - | Runs a program under Valgrind with `--leak-check=full`, `--show-leak-kinds=all`, `--track-origins=yes`, and `--track-fds=yes`. |
| `42clangd` | - | Creates a `.clangd` file in the current directory with `-Wall -Wextra -Werror` and common include paths (`includes/`, `include/`, `inc/`, `.`). |
| `42space` | `space` | Displays home directory quota usage (`df -h ~`), top 15 largest directories/files, and safe-to-clear caches. |
| `42sync [msg]` | `sync42` | Captures live local configs and pushes both `zed-setup` and `42-cluster-setup` to GitHub. |
| `brave-browser` | `brave` | Wraps `/usr/bin/brave-browser` with a 50 MB HTTP disk cache cap (`--disk-cache-size=52428800`). |

*(Run any command with `-h` or `--help` for full usage details).*

---

## Quick Installation

```bash
git clone git@github.com:ensui-dev/42-cluster-setup.git ~/repos/42-cluster-setup
cd ~/repos/42-cluster-setup
./install.sh
source ~/.zshrc
```
