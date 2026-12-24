#!/usr/bin/env bash
# shellcheck source-path=SCRIPTDIR/.. source-path=setup
. lib/setupstyle.sh
load_setupstyle || exit 1

# baseline
dirs=(".config" ".cache" ".local/share" ".local/state" ".ssh/sock")
symlinks=()

# jj
dirs+=(".config/git" ".config/jj")
symlinks+=("../../.dotfiles/configs/jj/config.toml .config/jj/config.toml")
## jj doesn't have a flag we can configure for global ignores
## but it does read config/git for a global gitignore
symlinks+=("../../.dotfiles/configs/git/gitignore_global .config/git/ignore")

# ghostty
dirs+=(".config/ghostty")
symlinks+=("../../.dotfiles/configs/ghostty/config .config/ghostty/config")

# rex
dirs+=(".config/rex")
symlinks+=("../../.dotfiles/configs/rex/init.lua .config/rex/init.lua")

# ssh
dirs+=(".ssh")
symlinks+=("../.dotfiles/configs/ssh/config .ssh/config")

# starship
# NB This should only have one .. because it's relative to the .config path and there's no starship subdir
symlinks+=("../.dotfiles/configs/starship/starship.toml .config/starship.toml")

# zed editor
dirs+=(".config/zed")
symlinks+=("../../.dotfiles/configs/zed/settings.json .config/zed/settings.json")
if [[ "$setupstyle" == *laptop* ]]; then
    symlinks+=("../../.dotfiles/configs/zed/keymap-qwerty.json .config/zed/keymap.json")
else
    symlinks+=("../../.dotfiles/configs/zed/keymap-workman.json .config/zed/keymap.json")
fi

# zsh
dirs+=(".config/zsh")
symlinks+=(".dotfiles/configs/zsh/home/.zshenv .zshenv")
symlinks+=("../../.dotfiles/configs/zsh/home/.config/zsh/.zshenv .config/zsh/.zshenv")
symlinks+=("../../.dotfiles/configs/zsh/home/.config/zsh/.zshrc .config/zsh/.zshrc")
symlinks+=("../../.dotfiles/configs/zsh/home/.config/zsh/.zprofile .config/zsh/.zprofile")

# Run
# shellcheck disable=SC2164
cd ~
for d in "${dirs[@]}"; do
    mkdir -p "$d"
done

did_symlink=0
for s in "${symlinks[@]}"; do
    read -r target link <<< "$s"
    if [ ! -e "$link" ]; then
        echo "Symlink $link does not exist, creating..."
        ln -ws "$target" "$link"
        did_symlink=1
    fi
done

if [ $did_symlink -eq 1 ]; then
    echo "Symlinks created. If running scripts by hand, you may need to open a new shell."
fi
