show() {
	echo ""
	kitty +kitten icat "$1"
	echo ""
}
compdef '_files -g "*.{png,jpg,jpeg,gif,webp,svg}"' show

set-anthropic-key() {
	security add-generic-password -U -a "$USER" -s "anthropic-api-key" -w && \
	export ANTHROPIC_API_KEY="$(security find-generic-password -ws anthropic-api-key 2>/dev/null)" && \
	echo "Updated anthropic-api-key in macOS Keychain (length: ''${#ANTHROPIC_API_KEY})."
}
