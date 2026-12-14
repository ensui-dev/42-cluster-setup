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
