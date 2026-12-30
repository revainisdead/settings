# Settings repo

- `init.sh` installs repo -> home, `collect.sh` copies home -> repo. Both overwrite, so diff first.
- Ask before changing vimrc.
- The API token in the git history (`curl_sk_in_docker` in `.bashrc`) is a dev token, not a real secret. No need to flag it or suggest rotating it.
- Machine-only values live in `~/.bashrc_local`, which is not collected.
