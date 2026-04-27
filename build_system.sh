#!/bin/bash

mkdir /usr/local/share/fonts
rsync -av ./NerdFonts/RobotoMono /usr/local/share/fonts
pacman -S micro hyprland quickshell ghostty git dysk 

curl -sS https://starship.rs/install.sh | sh

rsync -av ./starship.toml ~/.config/starship.toml

echo "eval "$(starship init bash)"" >> ~/.bashrc
source ~/.bashrc

sudo pacman -S --needed git base-devel
git clone --depth 1 https://github.com/HyDE-Project/HyDE ~/HyDE
cd ~/HyDE/Scripts
./install.sh
