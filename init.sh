#!/bin/bash

# Move all relevant dot files from this folder to home ~/
include=".bashrc .gitconfig .vimrc ssh_config claude_settings.json kitty.conf"

# Of those, replace these even if they already exist (the old file is kept as .bak)
replace=".bashrc .vimrc kitty.conf"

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

        # Enable interpretation of backslash escapes using `echo -e`
        cecho "\tConverting ssh_config to ${newName} in ${destination}" yellow
    fi

    # Special case for moving claude_settings.json to a different target name: settings.json
    if [ $name == "claude_settings.json" ]; then
        destination=~/.claude/     # with trailing slash
        newName="settings.json"
        mkdir -p "$destination"

        cecho "\tConverting claude_settings.json to ${newName} in ${destination}" yellow
    fi

    # Special case for kitty.conf, lives in kitty's config folder
    if [ $name == "kitty.conf" ]; then
        destination=~/.config/kitty/     # with trailing slash
        mkdir -p "$destination"
    fi

    finalpath="${destination}${newName}"

    # Include does contain name (whole word, otherwise .git matches .gitconfig)
    if [[ " $include " == *" $name "* ]]; then
        # Move the existing file out of the way first, ubuntu inits .bashrc for example
        if [[ " $replace " == *" $name "* ]] && [ -f "$finalpath" ]; then
            cecho "\tExisting ${finalpath} moved to ${finalpath}.bak" yellow
            mv --backup=numbered "$finalpath" "${finalpath}.bak"
        fi

        # Only copy over if file does not already exist
        if [ ! -f $finalpath ]; then
            cecho "Copying file ${name} to ${finalpath}" green
            cp -r "$SCRIPT_PATH/$name" "$finalpath"
        else
            cecho "File already exists $finalpath" red
        fi
    fi
done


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
            cecho "Copying directory ${name} to ${finalpath}" green
            cp -r $SCRIPT_PATH/$dir "$finalpath"
        else
            cecho "Directory already exists $finalpath" red
        fi
    fi
done

# Vim plugins
mkdir -p ~/.vim/autoload ~/.vim/bundle && curl -fLSso ~/.vim/autoload/pathogen.vim https://tpo.pe/pathogen.vim

# copilot cli install
curl -fsSL https://gh.io/copilot-install | bash



# TODO Doesn't work even when non-interactive exit is removed.
# source ~/.bashrc

# Set up pre-commit in project's .git/hooks directory
# Leverage install-hooks.sh to accomplish that

# step 1: move install-hooks.sh into .git/hooks
# cp $SCRIPT_PATH/git-hooks/install-hooks.sh $PROJECT_DIR/.git/hooks
# step 2: run install-hooks.sh



install_coc() {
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
