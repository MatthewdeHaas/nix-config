export UV_PYTHON_PREFERENCE=only-managed
export GPG_TTY=$TTY
export DIRENV_LOG_FORMAT=""

[ -f ~/.zshrc.local ] && source ~/.zshrc.local
if command -v security >/dev/null 2>&1; then
	export ANTHROPIC_API_KEY="$(security find-generic-password -ws anthropic-api-key 2>/dev/null)"
fi
