#!/usr/bin/env bash
set -e
mkdir -p ~/.local/bin ~/.ssh
mkdir -p ~/.local/share/applications
[ -f desktop/brave-browser.desktop ] && cp -v desktop/brave-browser.desktop ~/.local/share/applications/ && update-desktop-database ~/.local/share/applications 2>/dev/null || true

[ -f zshrc ] && cp -v zshrc ~/.zshrc
[ -f Xmodmap ] && cp -v Xmodmap ~/.Xmodmap
[ -f gitignore_global ] && cp -v gitignore_global ~/.gitignore_global && git config --global core.excludesfile ~/.gitignore_global
[ -f gitconfig ] && cp -v gitconfig ~/.gitconfig
[ -f ssh_config ] && cp -v ssh_config ~/.ssh/config && chmod 600 ~/.ssh/config
[ -f gnome-dconf.ini ] && dconf load /org/gnome/ < gnome-dconf.ini 2>/dev/null || true

cp -v bin/* ~/.local/bin/ 2>/dev/null && chmod +x ~/.local/bin/* || true
[ -f ~/.local/bin/42hw-detect ] && source ~/.local/bin/42hw-detect

echo "42 cluster configuration deployed!"

# Optionally bootstrap Zed if not yet installed
if [ ! -f "$HOME/.local/bin/zed" ]; then
    echo "Zed not found—cloning and bootstrapping zed-setup..."
    git clone git@github.com:ensui-dev/zed-setup.git "$HOME/repos/zed-setup" 2>/dev/null || true
    [ -x "$HOME/repos/zed-setup/bin/zed-bootstrap" ] && "$HOME/repos/zed-setup/bin/zed-bootstrap"
fi
