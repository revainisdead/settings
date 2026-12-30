# Plan: Add a config file to this repo

This repo keeps a developer's config files in one place so they can be carried
across machines. The flow is always the same three steps:

1. **Collect** — copy the config from wherever it lives on the current machine
   into this repo (`collect.sh`).
2. **Store** — commit the copy so the repo is the source of truth.
3. **Install** — on the next machine, copy the stored file back to the location
   the tool expects (`init.sh`).

`collect.sh` pulls *from* the home directory *into* the repo. `init.sh` pushes
*from* the repo back *out* to the home directory. Files in its `replace` list
(`.bashrc`, `.vimrc`, `kitty.conf`, `kitty_open_actions.conf`) replace the home copy, which is kept as `.bak`;
any other file is only written if it isn't already there.
`collect.sh` shows a diff and asks before replacing a repo file that differs.

## Naming convention

Files are stored at the repo root under a **flattened name** and remapped to
their real target path on install:

| Source on machine        | Stored in repo as       | Installed back to          |
|--------------------------|-------------------------|----------------------------|
| `~/.bashrc`              | `.bashrc`               | `~/.bashrc`                |
| `~/.ssh/config`          | `ssh_config`            | `~/.ssh/config`            |
| `~/.claude/settings.json`| `claude_settings.json`  | `~/.claude/settings.json`  |
| `~/.config/kitty/kitty.conf` | `kitty.conf`        | `~/.config/kitty/kitty.conf` |
| `~/.config/kitty/open-actions.conf` | `kitty_open_actions.conf` | `~/.config/kitty/open-actions.conf` |

A file that already sits at the repo root (like `.bashrc`) needs no remapping.
A file whose target is a subdirectory gets a flattened repo name plus a
**special case** in `init.sh` that restores its real directory and filename.

## Steps to add a new config

For a config at `<source path>` whose target directory is `<target dir>` and
filename is `<target name>`:

1. **Pick a flattened repo name**, e.g. `<tool>_<name>` (avoid collisions with
   existing root files).

2. **collect.sh** — add a copy line inside `updateSettings()`:

   ```sh
   collectFile <source path> $repo/<repo name>
   ```

3. **init.sh** — make the installer aware of the file:

   - Add `<repo name>` to the space-separated `include` list near the top.
     Add it to `replace` too if install should overwrite an existing home copy.
   - If the target isn't the repo root, add a special-case block (mirror the
     existing `ssh_config` / `claude_settings.json` blocks) before `finalpath` is built:

     ```sh
     if [ $name == "<repo name>" ]; then
         destination=<target dir>/     # trailing slash
         newName="<target name>"
         mkdir -p "$destination"
         cecho "\tConverting <repo name> to ${newName} in ${destination}" yellow
     fi
     ```

4. **Store** — copy the file in now so it's tracked:

   ```sh
   ./collect.sh        # or copy the single file by hand
   git add <repo name> collect.sh init.sh
   git commit
   ```

5. **Verify** — on a fresh checkout (or in a scratch `HOME`), run `./init.sh`
   and confirm the file lands at `<target dir>/<target name>`.

## Secrets

`init.sh` and `collect.sh` move files verbatim, except that `collect.sh` swaps
hardcoded `Token <40 hex>` values in `.bashrc` for `$SK_API_TOKEN`. Before committing, check the
file for real credentials (tokens, passwords, private keys). Endpoints, IDs,
and non-secret settings are fine; anything sensitive should be gitignored or
kept out of the repo.

`aws_config` and `tt_config.json` are for local use only: never commit them. They are
not gitignored (they show as untracked on purpose), and `collect.sh` / `init.sh` do not copy them.
