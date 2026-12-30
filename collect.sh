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

# Copy one file from home to the repo. If the repo copy is different, show what
# would change and ask first: the repo can be newer than home (default is no).
collectFile() {
    local src="$1" dest="$2" new answer
    if [ ! -f "$src" ]; then
        echo "Not in home, skipped: $src"
        return
    fi

    new=$(mktemp)
    cp "$src" "$new"
    if [ "$(basename "$dest")" == ".bashrc" ]; then
        redactTokens "$new"
    fi

    if [ -f "$dest" ] && ! cmp -s "$new" "$dest"; then
        echo
        echo "=== $dest  (- repo now, + from home)"
        diff -u "$dest" "$new" | tail -n +3
        answer=n
        read -r -p "Replace the repo copy of $(basename "$dest")? [y/N] " answer
        if [[ "$answer" != [yY]* ]]; then
            echo "Kept repo copy: $dest"
            rm -f "$new"
            return
        fi
    fi

    # cat keeps the mode of an existing repo file
    createDirIfDoesNotExist "$(dirname "$dest")"
    cat "$new" > "$dest"
    rm -f "$new"
}

# Copy every file in a home directory, one by one
collectDir() {
    local file
    [ -d "$1" ] || return
    while IFS= read -r -u 3 file; do
        collectFile "$1/$file" "$2/$file"
    done 3< <(cd "$1" && find . -type f | sed 's|^\./||' | sort)
}

updateSettings() {
    local repo=~/bin/settings
    collectFile ~/.bashrc $repo/.bashrc
    collectFile ~/.vimrc $repo/.vimrc
    collectFile ~/.gitconfig $repo/.gitconfig
    collectFile ~/.ssh/config $repo/ssh_config
    collectFile ~/.claude/settings.json $repo/claude_settings.json
    collectFile ~/.config/kitty/kitty.conf $repo/kitty.conf
    collectFile ~/.config/kitty/open-actions.conf $repo/kitty_open_actions.conf

    # Other files included by default in .copilot, just grab agents and skills
    collectDir ~/.copilot/agents $repo/.copilot/agents
    collectDir ~/.copilot/skills $repo/.copilot/skills
}

# settings_list="~/.bashrc ~/.vimrc ~/.gitconfig ~/.ssh/config"
# DEST=~/bin/settings
#
# for file in $settings_list
#     # check for existence of DEST
#     # if it does not exist, git clone "git@github-revainisdead:revainisdead/settings.git"
#     cp file $DEST

echo Copying config files from home directory to settings repository: ~/bin/settings
updateSettings
