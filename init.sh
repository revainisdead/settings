#!/bin/bash

# Move all relevant dot files from this folder to home ~/
include=".bashrc .gitconfig .vimrc ssh_config claude_settings.json kitty.conf kitty_open_actions.conf"

# Of those, replace these even if they already exist (the old file is kept as .bak)
replace=".bashrc .vimrc kitty.conf kitty_open_actions.conf"

# Optional: --copilot also installs the GitHub Copilot CLI (not done by default)
# Optional: name files to install only those, and skip the downloads below
# ex. `./init.sh kitty.conf`
copilot=no
names=()
for name in "$@"; do
    if [ "$name" == "--copilot" ]; then
        copilot=yes
        continue
    fi
    if [[ " $include " != *" $name "* ]]; then
        echo "Unknown file: $name (choose from: $include)" >&2
        exit 1
    fi
    names+=("$name")
done
if [ ${#names[@]} -gt 0 ]; then
    include="${names[*]}"
fi

set -e
pushd $(dirname $0) > /dev/null
SCRIPT_PATH=$(pwd -P)
popd > /dev/null
# cd $SCRIPT_PATH/..

source $SCRIPT_PATH/utils.sh

# Point of this script is to move hidden files from this repo to the
# home directory, so must be able to move dot files with mv/cp command
# (disabled by default), use this command as a fix, for just this script
shopt -s dotglob

for path in $SCRIPT_PATH/*
do
    name=`basename $path`
    newName=$name
    destination=~/      # with trailing slash

    # Special case for moving ssh_config to a different target name: config
    if [ $name == "ssh_config" ]; then
        destination=~/.ssh/     # with trailing slash
        newName="config"
        mkdir -p -m 700 "$destination"
    fi

    # Special case for moving claude_settings.json to a different target name: settings.json
    if [ $name == "claude_settings.json" ]; then
        destination=~/.claude/     # with trailing slash
        newName="settings.json"
        mkdir -p "$destination"
    fi

    # Special case for kitty.conf, lives in kitty's config folder
    if [ $name == "kitty.conf" ]; then
        destination=~/.config/kitty/     # with trailing slash
        mkdir -p "$destination"
    fi

    # Special case for kitty_open_actions.conf, the name kitty looks for is open-actions.conf
    if [ $name == "kitty_open_actions.conf" ]; then
        destination=~/.config/kitty/     # with trailing slash
        newName="open-actions.conf"
        mkdir -p "$destination"
    fi

    finalpath="${destination}${newName}"

    # Include does contain name (whole word, otherwise .git matches .gitconfig)
    if [[ " $include " == *" $name "* ]]; then
        if [ ! -f "$finalpath" ]; then
            cp "$SCRIPT_PATH/$name" "$finalpath"
            cecho "Installed:  ${finalpath}" green
        elif cmp -s "$SCRIPT_PATH/$name" "$finalpath"; then
            cecho "Unchanged:  ${finalpath}" normal
        elif [[ " $replace " == *" $name "* ]]; then
            # Move the existing file out of the way first, ubuntu inits .bashrc for example
            mv --backup=numbered "$finalpath" "${finalpath}.bak"
            cp "$SCRIPT_PATH/$name" "$finalpath"
            cecho "Updated:    ${finalpath} (old one saved as ${newName}.bak)" green
        else
            cecho "Kept yours: ${finalpath} (differs from the repo, see \`make diff\`)" yellow
        fi
    fi
done

# Open kitty windows use the new config right away, no alt+f5 needed
if [[ " $include " == *" kitty"* ]]; then
    "$SCRIPT_PATH/scripts/reload_kitty.sh"
fi

# copilot cli install, only when asked for
if [ $copilot == yes ]; then
    curl -fsSL https://gh.io/copilot-install | bash
fi

# Only specific files were asked for, done
if [ ${#names[@]} -gt 0 ]; then
    exit 0
fi

include_dirs=".copilot"

# move all directories in include_dirs to it's init location in home directory `~`
for dir in $include_dirs; do
    name=`basename $dir`
    newName=$name
    destination=~/      # with trailing slash

    finalpath="${destination}${newName}"

    if [ -d $SCRIPT_PATH/$dir ]; then
        # Only copy over if dir does not already exist
        if [ ! -d $finalpath ]; then
            cp -r $SCRIPT_PATH/$dir "$finalpath"
            cecho "Installed:  ${finalpath}" green
        else
            cecho "Kept yours: ${finalpath} (existing folders are never changed)" yellow
        fi
    fi
done

# Vim plugins
mkdir -p ~/.vim/autoload ~/.vim/bundle && curl -fLSso ~/.vim/autoload/pathogen.vim https://tpo.pe/pathogen.vim


# TODO Doesn't work even when non-interactive exit is removed.
# source ~/.bashrc

# Set up pre-commit in project's .git/hooks directory
# Leverage install-hooks.sh to accomplish that

# step 1: move install-hooks.sh into .git/hooks
# cp $SCRIPT_PATH/git-hooks/install-hooks.sh $PROJECT_DIR/.git/hooks
# step 2: run install-hooks.sh



install_coc() {
    # Already installed, cloning again would fail
    if [ -d ~/.vim/bundle/coc.nvim ]; then
        cecho "Unchanged:  ~/.vim/bundle/coc.nvim (already installed)" normal
        return
    fi

    # Vim plugin installation
    pushd ~/.vim/bundle/

    # confirm git connection, ssh key, etc.
    git clone -b release git@github.com:neoclide/coc.nvim.git

    pushd coc.nvim

    npm i

    popd
    popd
}
install_coc

# WSL needs a few apt packages too, not run from here because it needs sudo
if grep -qi microsoft /proc/sys/kernel/osrelease; then
    cecho "On WSL: run \`make wsl\` to install the packages this config needs" yellow
fi
