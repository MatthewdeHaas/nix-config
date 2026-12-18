show() {
	echo ""
	kitty +kitten icat "$1"
	echo ""
}
compdef '_files -g "*.{png,jpg,jpeg,gif,webp,svg}"' show

set-keychain-env() {
	local var_name="$1"
	local service="$2"

	if security add-generic-password -U -a "$USER" -s "$service" -w; then
		load-keychain-env "$var_name" "$service"
		local val="''${(P)var_name}"
		echo "Updated $service in macOS Keychain (length: ''${#val})."
	fi
}


# Load a key from macOS Keychain into an environment variable if present
load-keychain-env() {
	local var_name="$1"
	local service="$2"

	if command -v security >/dev/null 2>&1; then
		local secret
		if secret="$(security find-generic-password -a "$USER" -s "$service" -w 2>/dev/null)" && [[ -n "$secret" ]]; then
			export "$var_name"="$secret"
		fi
	fi
}

# Convenience setters
set-anthropic-key() { set-keychain-env "ANTHROPIC_API_KEY" "anthropic-api-key"; }
set-gemini-key()    { set-keychain-env "GEMINI_API_KEY" "gemini-api-key"; }
