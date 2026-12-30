#!/bin/bash

# Set up what this config needs on Ubuntu in WSL. Run once per machine with
# `make wsl`. Safe to run again: only installs what is missing.
# `ubuntu/wsl_setup.sh --check` only shows what is missing.

source "$(dirname "$0")/../utils.sh"

# To add a package: put it here with the reason
packages=(
    kitty       # terminal, shows images (kitty.conf)
    vim-gtk3    # vim with the system clipboard, for shift-y / shift-p in .vimrc
    wslu        # wslview: opens web links in the Windows browser
    xdg-utils   # xdg-open: used by other programs, and aliases openpdf / openpic
)

isWsl() {
    grep -qi microsoft /proc/sys/kernel/osrelease
}

if ! isWsl; then
    cecho "Not WSL, nothing to do" yellow
    exit 0
fi

missing=()
for name in "${packages[@]}"; do
    if dpkg-query -W -f='${Status}' "$name" 2> /dev/null | grep -q "ok installed"; then
        cecho "Already installed: $name" green
    else
        cecho "Missing: $name" yellow
        missing+=("$name")
    fi
done

if [ ${#missing[@]} -eq 0 ]; then
    cecho "WSL setup is complete" green
    exit 0
fi

if [ "$1" == "--check" ]; then
    exit 1
fi

# No recommends: wslu would pull in about 45 packages that are not needed
sudo apt-get update && sudo apt-get install --no-install-recommends "${missing[@]}" || exit 1
cecho "Done. Test links with: wslview https://example.com" green
