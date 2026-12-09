LANG_TEST_TARGETS += alias-check

##@ Zsh plugin

alias-check: ## Fail on an alias that shadows a binary or uses a podman subcommand or flag that does not exist
	zsh check.zsh

.PHONY: alias-check
