#!/bin/bash

[[ ! -d $HOME/.config ]] && mkdir $HOME/.config

echo -n "Copying 'ranger'..."
cp -r ./config/ranger $HOME/.config
echo "OK"

echo -n "Copying 'gitconfig'..."
cp -r ./config/gitconfig $HOME/.gitconfig
echo "OK"

echo -n "Copying 'gitignore'..."
cp -r ./config/gitignore $HOME/.gitignore
echo "OK"

echo -n "Copying 'editorconfig'..."
cp -r ./config/editorconfig $HOME/.editorconfig
echo "OK"

echo -n "Copying 'kitty'..."
mkdir -p $HOME/.config/kitty
cp -r ./config/kitty.conf $HOME/.config/kitty/kitty.conf
echo "OK"

[[ ! -d $ME/dotfiles-node ]] && mkdir $ME/dotfiles-node
[[ ! -d $ME/dotfiles-node/clipr ]] && git clone git@github.com:slammayjammay/clipr $ME/dotfiles-node/clipr

echo ""
echo "Don't forget:"
echo "- in \$HOME/.zshenv, source \$ME/dotfiles/shell/env.sh"
echo "- in \$HOME/.zshrc, source \$ME/dotfiles/shell/rc.sh"
echo "- in \$HOME/.vim/vimrc, source \$ME/dotfiles/vim/index.vim"
echo "- set clipboard aliases cget and cset (cc)"
