#!/bin/bash

# Test init.sh and collect.sh in a scratch home. Never touches the real home,
# and curl/git/npm are replaced with stubs so nothing is downloaded. pgrep is a stub
# too, so open kitty windows are not reloaded.

REPO=$(cd "$(dirname "$0")/.." && pwd -P)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
FAILED=0

mkdir -p "$TMP/stub"
for cmd in curl git npm pgrep; do
    printf '#!/bin/bash\necho "%s $*" >> "%s"\n[ %s = git ] && mkdir -p coc.nvim\nexit 0\n' $cmd "$TMP/calls" $cmd > "$TMP/stub/$cmd"
    chmod +x "$TMP/stub/$cmd"
done

newHome() {
    H="$TMP/$1"
    S="$H/bin/settings"
    mkdir -p "$H/bin"
    cp -r "$REPO" "$S"
}
run() { HOME="$H" PATH="$TMP/stub:$PATH" bash "$S/$1" "${@:2}" > "$TMP/log" 2>&1; }
check() {
    if "${@:2}"; then echo "PASS $1"; else echo "FAIL $1"; FAILED=1; fi
}
gotCopilot() { grep -qs "copilot-install" "$TMP/calls"; }
lookedForKitty() { grep -qs "^pgrep .*kitty" "$TMP/calls"; }
hasToken() { grep -qE 'Token [0-9a-f]{40}' "$1"; }
not() { ! "$@"; }

newHome new
check "install on a new machine" run init.sh
check "no copilot cli by default" not gotCopilot
check "ssh config installed" cmp -s "$REPO/ssh_config" "$H/.ssh/config"

newHome old
mkdir -p "$H/.config/kitty"
echo "local bashrc 'Token $(printf 'a%.0s' {1..40})'" > "$H/.bashrc"
echo "local kitty" > "$H/.config/kitty/kitty.conf"
echo "local git" > "$H/.gitconfig"
cp "$H/.bashrc" "$TMP/bashrc"

run collect.sh < /dev/null
check "collect without a yes keeps the repo" diff -r "$REPO" "$S"
yes y | run collect.sh
check "collect with a yes takes home" cmp -s "$H/.gitconfig" "$S/.gitconfig"
check "collect redacts tokens" not hasToken "$S/.bashrc"
check "collect leaves home alone" cmp -s "$TMP/bashrc" "$H/.bashrc"

cp "$REPO/.bashrc" "$REPO/.gitconfig" "$REPO/kitty.conf" "$S/"
rm "$TMP/calls"
check "install only gitconfig" run init.sh .gitconfig
check "no kitty reload without a kitty file" not lookedForKitty
check "install only kitty" run init.sh kitty.conf
check "kitty reloaded" lookedForKitty
check "kitty replaced" cmp -s "$REPO/kitty.conf" "$H/.config/kitty/kitty.conf"
check "old kitty kept" grep -q "local kitty" "$H/.config/kitty/kitty.conf.bak"
check "bashrc not touched" cmp -s "$TMP/bashrc" "$H/.bashrc"
check "unknown file refused" not run init.sh nope.conf
check "full install" run init.sh
check "kitty open actions installed" cmp -s "$REPO/kitty_open_actions.conf" "$H/.config/kitty/open-actions.conf"
check "old bashrc kept" cmp -s "$TMP/bashrc" "$H/.bashrc.bak"
check "says gitconfig was kept" grep -q "Kept yours: .*/.gitconfig" "$TMP/log"
check "install twice" run init.sh
check "says bashrc is unchanged" grep -q "Unchanged: .*/.bashrc" "$TMP/log"
check "no new backup when unchanged" not test -e "$H/.bashrc.bak.~1~"
echo "newer edit" >> "$H/.bashrc"
check "install over a newer edit" run init.sh .bashrc
check "says bashrc was updated" grep -q "Updated: .*/.bashrc" "$TMP/log"
check "newer edit kept" grep -q "newer edit" "$H/.bashrc.bak"
check "first bashrc still kept" cmp -s "$TMP/bashrc" "$H/.bashrc.bak.~1~"
check "existing gitconfig left alone" grep -q "local git" "$H/.gitconfig"
check "still no copilot cli" not gotCopilot
check "install with --copilot" run init.sh --copilot
check "copilot cli installed when asked" gotCopilot

exit $FAILED
