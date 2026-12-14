#!/usr/bin/env bash
set -e
mkdir -p ~/.local/bin
[ -f zshrc ] && cp -v zshrc ~/.zshrc
[ -f Xmodmap ] && cp -v Xmodmap ~/.Xmodmap && [ -n "$DISPLAY" ] && xmodmap ~/.Xmodmap 2>/dev/null || true
[ -f gitignore_global ] && cp -v gitignore_global ~/.gitignore_global && git config --global core.excludesfile ~/.gitignore_global
cp -v bin/* ~/.local/bin/ 2>/dev/null && chmod +x ~/.local/bin/* || true
echo "42 cluster configuration deployed!"
