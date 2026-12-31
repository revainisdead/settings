# Run `make` to list the commands

SHELL := /bin/bash
.DEFAULT_GOAL := help
.PHONY: help dev diff install kitty wsl remote collect check test

help: ## List commands
	@grep -E '^[a-z]+:.*## ' Makefile | awk -F ':.*## ' '{printf "  make %-9s %s\n", $$1, $$2}'

dev: ## Quick build after an edit: install .bashrc/.vimrc/kitty files, reload kitty (no downloads)
	./init.sh .bashrc .vimrc kitty.conf kitty_open_actions.conf

diff: ## Show differences: - home, + repo (changes nothing)
	@while read -r home repo; do diff -ru "$$HOME/$$home" "$$repo" || true; done <<< "$$PAIRS"

install: ## Install repo -> home, old .bashrc/.vimrc/kitty.conf kept as .bak
	./init.sh

kitty: ## Install only the kitty files and reload kitty, old ones kept as .bak
	./init.sh kitty.conf kitty_open_actions.conf

wsl: ## Install the Ubuntu packages this config needs on WSL (asks for sudo)
	./ubuntu/wsl_setup.sh

# Syntax: git@<Host name in ~/.ssh/config>:<github user>/<repo>.git
remote: ## Point origin at GitHub over ssh, as revainisdead (Host in ~/.ssh/config)
	git remote set-url origin git@github-revainisdead:revainisdead/settings.git
	git remote -v
	git ls-remote --heads origin

collect: ## Copy home -> repo, asks before replacing
	./collect.sh

check: ## Check shell syntax
	@for f in *.sh scripts/*.sh ubuntu/*.sh git_hooks/* .bashrc; do bash -n "$$f" || exit 1; done; echo "Syntax ok"

test: ## Test install and collect in a scratch home
	@bash scripts/test_sync.sh

define PAIRS
.bashrc .bashrc
.vimrc .vimrc
.gitconfig .gitconfig
.ssh/config ssh_config
.claude/settings.json claude_settings.json
.config/kitty/kitty.conf kitty.conf
.config/kitty/open-actions.conf kitty_open_actions.conf
.copilot/agents .copilot/agents
.copilot/skills .copilot/skills
endef
export PAIRS
