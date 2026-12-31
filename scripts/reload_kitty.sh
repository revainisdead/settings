#!/bin/bash

# Reload kitty.conf in every open kitty, same as pressing alt+f5 in each one.
# Kitty reloads when it gets the signal SIGUSR1.

source "$(dirname "$0")/../utils.sh"

# SIGUSR1 stops a program that does not listen for it (ex. `kitty +kitten ...`),
# so only signal the ones that do. It is signal 10, which is bit 0x200 in these masks.
listensForReload() {
    local name mask
    while read -r name mask; do
        case $name in
            SigBlk:|SigCgt:) (( 0x$mask & 0x200 )) && return 0 ;;
        esac
    done 2> /dev/null < "/proc/$1/status"
    return 1
}

count=0
for pid in $(pgrep -u "$(id -u)" -x kitty); do
    if listensForReload "$pid" && kill -USR1 "$pid"; then
        count=$((count + 1))
    fi
done

if [ $count -gt 0 ]; then
    cecho "Reloaded:   kitty.conf in $count open kitty" green
else
    cecho "No open kitty to reload" normal
fi
