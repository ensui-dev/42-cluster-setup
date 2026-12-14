# Path & Oh My Zsh
export PATH="$HOME/.local/bin:$PATH"
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="darkblood"

# Speed up git status in large repos
DISABLE_UNTRACKED_FILES_DIRTY="true"
plugins=(git)

source "$ZSH/oh-my-zsh.sh"

# Default Editors & 42 Header Identity
export EDITOR="zed"
export VISUAL="zed"
export USER="mju-ferr"
export MAIL="mju-ferr@student.42lisboa.com"

# 42 Compilers, Sanitizers & Linters
alias c="cc -Wall -Wextra -Werror -g -fdiagnostics-color=always"
alias ccsan="cc -Wall -Wextra -Werror -g -fdiagnostics-color=always -fsanitize=address,undefined"
alias cctsan="cc -Wall -Wextra -Werror -g -fdiagnostics-color=always -pthread -fsanitize=thread"
alias n="norminette"
alias norm="norminette"
alias v="vim"
alias py="python3"
alias flake="$HOME/.local/bin/flake8"

# Fast Git Shortcuts
alias gs="git status -sb"
alias gl="git log --oneline --graph --decorate -n 15"
alias gd="git diff"
gacp() { git add -A && git commit -m "${1:-Update}" && git push; }

# Zed & 42 Cluster Utilities
alias zshconfig="zed ~/.zshrc"
alias zclean="zed-clean"
alias space="42space"
alias sync42="42sync"

(zed-clean >/dev/null 2>&1 &)
[ -f "$HOME/.local/bin/42hw-detect" ] && source "$HOME/.local/bin/42hw-detect"
alias brave="brave-browser --disk-cache-size=52428800"

# Clean, deduplicated history shared across all terminal tabs
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt SHARE_HISTORY

# Quick project & eval directory switcher
proj() {
  local target
  target=$(ls -d ~/repos/* /tmp/42eval_* 2>/dev/null | xargs -n1 basename 2>/dev/null | sort -u)
  if [ -z "$1" ]; then
    echo "Available projects/evals:"
    ls -d ~/repos/* /tmp/42eval_* 2>/dev/null || echo "None"
    return 0
  fi
  if [ -d "$HOME/repos/$1" ]; then
    cd "$HOME/repos/$1"
  elif [ -d "/tmp/$1" ]; then
    cd "/tmp/$1"
  else
    echo "Project '$1' not found in ~/repos or /tmp"
  fi
}

# Instant screen lock
alias lock="xdg-screensaver lock 2>/dev/null || gnome-screensaver-command -l 2>/dev/null"

# Load fzf keybindings if installed on this cluster PC
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh

# Silent quota guard (warns only if home usage >= 80%)
USED_PCT=$(df ~ | awk 'NR==2 {gsub("%",""); print $5}')
[ "${USED_PCT:-0}" -ge 80 ] && echo "\033[1;31m[WARNING] Home quota is at ${USED_PCT}%! Run 'space' to free up space.\033[0m"
