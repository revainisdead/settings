# Settings repo

Christian's config files, carried between machines. Must live at `~/bin/settings` (paths are hardcoded in `collect.sh` and `.bashrc`).

## Rules

- Ask before changing vimrc.
- The API token in the git history (`curl_sk_in_docker` in `.bashrc`) is a dev token, not a real secret. No need to flag it or suggest rotating it.
- Machine-only values live in `~/.bashrc_local`, which is not collected. It sets `SK_API_TOKEN` and `DPP_ADMIN_EMAIL`; create it by hand on a new machine.
- `aws_config` and `tt_config.json` are local only: never commit them. They are deliberately not in `.gitignore`, so they show as untracked.

## Commands

Run `make` to list them: `make dev` (quick build after an edit: installs `.bashrc`, `.vimrc` and the kitty files, reloads kitty, no downloads), `make diff` (home vs repo), `make install`, `make kitty` (only the kitty files, no downloads), `make wsl` (apt packages needed on WSL, asks for sudo), `make remote` (point origin at the `github-revainisdead` ssh alias), `make collect`, `make check` (syntax), `make test` (both scripts in a scratch home). `./init.sh <file>...` installs only the named files.

## Install and collect

`init.sh` installs repo -> home. `collect.sh` copies home -> repo. The two sides can each have newer edits, so diff first.

| Repo | Home | `init.sh` if the home file exists |
|---|---|---|
| `.bashrc` | `~/.bashrc` | replaces, old kept as `.bak` |
| `.vimrc` | `~/.vimrc` | replaces, old kept as `.bak` |
| `kitty.conf` | `~/.config/kitty/kitty.conf` | replaces, old kept as `.bak` |
| `kitty_open_actions.conf` | `~/.config/kitty/open-actions.conf` | replaces, old kept as `.bak` |
| `.gitconfig` | `~/.gitconfig` | leaves home alone |
| `ssh_config` | `~/.ssh/config` | leaves home alone |
| `claude_settings.json` | `~/.claude/settings.json` | leaves home alone |
| `.copilot/` | `~/.copilot/` | leaves home alone (whole directory) |

- `init.sh` prints one line per file: `Installed`, `Unchanged` (same as the repo, no new backup), `Updated` (old one in `.bak`) or `Kept yours` (home differs and is left alone).
- Installing a kitty file also reloads every open kitty (`scripts/reload_kitty.sh`, same as alt+f5). Open terminals still need `source ~/.bashrc`.
- Older backups become `.bak.~1~`, `.bak.~2~`; the highest number is the most recent of those, and plain `.bak` is the newest of all.
- `init.sh` also downloads pathogen and clones coc.nvim (needs a GitHub ssh key and npm). The Copilot CLI is only installed with `./init.sh --copilot`.
- `collect.sh` shows a diff and asks before replacing a repo file that differs (default no). It also replaces hardcoded API tokens in `.bashrc` with `$SK_API_TOKEN`; the home file is not changed.
- To change a config: run `make diff` first to check home has no edits the repo is missing, edit the file here in the repo (never the home copy), then install it (`make kitty`, `./init.sh <file>`, or `make install` for everything).
- If `make diff` shows home edits, bring them into the repo first (`make collect`, or by hand), or install will move them to `.bak`.
- Adding a new config file: follow `plans/PLAN.md`.
- After changing either script, run `make check test`. `scripts/test_sync.sh` uses a scratch `HOME` and stubs `curl`, `git`, `npm` and `pgrep`.

## Machine notes

- Packages needed on WSL are listed with reasons in `ubuntu/wsl_setup.sh`; add new ones there.
- The current machine is Ubuntu on WSL2. `kitty.conf` sets `linux_display_server x11` because Wayland can lose keyboard focus after alt-tab under WSLg.
- `kitty_mod` is `alt`, chosen knowing it takes over some alt shortcuts in bash, Copilot in vim and Claude Code. Don't use plain `ctrl`: it takes over ctrl+c, ctrl+z, ctrl+r and vim's ctrl+w. Set tab title is moved to alt+shift+t, because its default would be the same key as new tab. alt+j / alt+k are next / previous window (default is `]` / `[`, now unmapped); alt+arrow resizes by moving the bar next to the window in that direction, using `scripts/kitty_resize.py`, which kitty runs from the repo (defaults were scroll by line, which now has no key, and previous / next tab). ctrl+alt+j / ctrl+alt+k are next / previous tab. alt+n is new tab, same as alt+t (default is new OS window, which now has no key). alt+m maximizes the current window and back (toggles the stack layout, no default key). alt+1 to alt+0 go to tab 1 to 10 (default is windows). alt+f / alt+b (move window) are unmapped, so they stay word forward / back in the terminal. alt+d closes the current window, asking first if a program is running in it (default is alt+w, now unmapped); this takes over delete word forward in bash. When a kitty key changes, update `cheatsheets/kitty.md` too.
- Links: clicking an image link shows it in the terminal with icat (`kitty_open_actions.conf`); other links open in the Windows browser with `wslview` (package `wslu`, installed by `make wsl`). Inside programs that take the mouse, use alt+click (added in `kitty.conf`) or ctrl+shift+click.
- Copy and paste: selecting text copies to the clipboard shared with Windows; shift+insert and middle-click paste that clipboard, not the primary selection. ctrl+v is not mapped on purpose: Claude Code uses it to paste images and vim for block select.
- `ssh_config` names keys that may not exist on every machine (`chall-incyte_id_rsa`, `revainisdead_id_rsa`), so check `~/.ssh` before installing it over a working config.

## Not installed by init.sh

`.Xdefaults`, `.asoundrc`, `.psqlrc`, `.xsession`, `cheatsheets/`, `git_hooks/`, `scripts/`, `ubuntu/`, `win/`, `workflows/` are kept for reference or run by hand. `utils.sh` (colored `cecho`) is sourced by `.bashrc` and `init.sh` from the repo, so don't move it.
