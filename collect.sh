#!/bin/bash


createDirIfDoesNotExist() {
    if [ ! -d "$1" ]; then
        mkdir -p "$1"
    fi
}

# Keep hardcoded API tokens out of the repo: only the collected copy is changed,
# the live file keeps working. Set SK_API_TOKEN when installing on a new machine.
redactTokens() {
    sed -i -E 's/Token [0-9a-f]{40}/Token $SK_API_TOKEN/g' "$1"
}

updateSettings() {
    cp ~/.bashrc ~/bin/settings/
    redactTokens ~/bin/settings/.bashrc
    cp ~/.vimrc ~/bin/settings/
    cp ~/.gitconfig ~/bin/settings/
    cp ~/.ssh/config ~/bin/settings/ssh_config
    cp ~/.claude/settings.json ~/bin/settings/claude_settings.json
    cp ~/.config/kitty/kitty.conf ~/bin/settings/

    # Other files included by default in .coplilot, just grab agents
    createDirIfDoesNotExist ~/bin/settings/.copilot/agents
    cp -r ~/.copilot/agents/* ~/bin/settings/.copilot/agents

    # Other files included by default in .coplilot, just grab skills
    createDirIfDoesNotExist ~/bin/settings/.copilot/skills
    cp -r ~/.copilot/skills/* ~/bin/settings/.copilot/skills
}

# settings_list="~/.bashrc ~/.vimrc ~/.gitconfig ~/.ssh/config"
# DEST=~/bin/settings
#
# for file in $settings_list
#     # check for existence of DEST
#     # if it does not exist, git clone "git@github-revainisdead:revainisdead/settings.git"
#     cp file $DEST

echo Copying config files from home directory to settings repository: $(pwd)
updateSettings
