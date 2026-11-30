#!/usr/bin/env bash
# Installe la config : liens symboliques vers ~ et vers VS Code, + extensions.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
link() { # link <source> <cible>
    mkdir -p "$(dirname "$2")"
    [ -e "$2" ] && [ ! -L "$2" ] && mv "$2" "$2.bak-$(date +%Y%m%d-%H%M%S)"
    ln -sf "$1" "$2" && echo "lié : $2"
}
for f in .bashrc .bash_aliases .fzf_bindings.bash .shell_functions .bash_logout .profile; do
    link "$DIR/bash/$f" "$HOME/$f"
done
VS="$HOME/.config/Code/User"
link "$DIR/vscode/settings.json"    "$VS/settings.json"
link "$DIR/vscode/keybindings.json" "$VS/keybindings.json"

command -v fzf >/dev/null || { echo "Installation de fzf..."; sudo apt-get install -y fzf; }

if command -v code >/dev/null; then
    grep -v '^\s*$' "$DIR/vscode/extensions.txt" | xargs -n1 code --install-extension
else
    echo "'code' introuvable : installe les extensions de vscode/extensions.txt à la main."
fi
echo "Terminé. Lance : source ~/.bashrc"
