{ pkgs, ... }:

{
  programs.pi-coding-agent = {
    enable = true;

    extraPackages = with pkgs; [
      ripgrep
      fd
      resvg
    ];

    # Generates ~/.pi/agent/settings.json
    settings = {
      defaultProvider = "anthropic";
      defaultModel = "claude-haiku-5-5";
      defaultThinkingLevel = "low";

      enabledModels = [
        "anthropic/claude-haiku-5-5"
        "anthropic/claude-sonnet-5-5"
      ];
      packages = [
        "npm:@monotykamary/pi-math"
      ];
    };

    # Generates ~/.pi/agent/AGENTS.md
    context = ''
      This is a test AGENTS.md file
    '';
  };

	# Read the Anthropic key from the MacOS keychain
  home.file.".pi/agent/auth.json".text = builtins.toJSON {
		force = true;
    anthropic = {
      type = "api_key";
      key = "!security find-generic-password -ws 'anthropic-api-key'";
    };
  };

  # Alias for read-only sessions
  home.shellAliases = {
    pi-study = "pi --tools read";
  };
}
