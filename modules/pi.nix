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
				"google/gemini-4-hydrogen"
				"google/gemini-3.8-flash"
        "anthropic/claude-haiku-5-5"
        "anthropic/claude-sonnet-5-5"
      ];
      packages = [
        "npm:@monotykamary/pi-math"
        "git:github.com/kyaulabs/pi-images"
      ];
    };

    # Generates ~/.pi/agent/AGENTS.md
    context = ''
      This is a test AGENTS.md file
    '';
  };

  # Alias for read-only sessions
  home.shellAliases = {
    pi = "TERM=xterm-kitty pi";
    pi-study = "TERM=xterm-kitty pi --tools read";
  };
}
