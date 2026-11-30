#!/bin/bash
set -e 

REPO="$HOME/gitstuff/dotfiles"
EMACS_ELPA="$HOME/.emacs.d/elpa/"

mkdir -p "$REPO"
mkdir -p "$REPO/.emacs.d/elpa"
mkdir -p "$REPO/scripts"

[ -f "$HOME/.emacs" ] && cp "$HOME/.emacs" "$REPO/"
[ -f "$HOME/.emacs.custom.el" ] && cp "$HOME/.emacs.custom.el" "$REPO/"
[ -d "$EMACS_ELPA" ] && cp -ru "$EMACS_ELPA" "$REPO/.emacs.d/"
[ -f "$HOME/scripts/github-dotfiles-sync.sh" ] && cp "$HOME/scripts/github-dotfiles-sync.sh" "$REPO/scripts/"

cd "$REPO"

# git stuff
git add .
if ! git diff-index --quiet HEAD; then
    git commit -m "Auto-sync Emacs config: $(date +'%Y-%m-%d %H:%M:%S')"
    git push origin main
fi
