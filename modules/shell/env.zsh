export UV_PYTHON_PREFERENCE=only-managed
export GPG_TTY=$TTY
export DIRENV_LOG_FORMAT=""

[ -f ~/.zshrc.local ] && source ~/.zshrc.local

load-keychain-env "ANTHROPIC_API_KEY" "anthropic-api-key"
load-keychain-env "GEMINI_API_KEY" "gemini-api-key"
