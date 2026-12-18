{ pkgs, ... }:

{
	programs.tmux = {
		enable = true;
		shell = "${pkgs.zsh}/bin/zsh";
		terminal = "tmux-256color";
		mouse = true;

		# Theme + config
		plugins = with pkgs.tmuxPlugins; [
      {
        plugin = catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavor 'mocha'
          set -g @catppuccin_window_status_style "slanted"
          set -g @catppuccin_status_modules_right "application session date_time"
        '';
      }
    ];

		# Cursor adjustments
		extraConfig = ''
      # Hide the status bar (as per your config)
      set -g status off

      # Pass cursor shape sequences to Kitty
      # This ensures your Neovim cursor stays a beam in Insert mode inside Tmux
      set -as terminal-overrides ',xterm-kitty:Ss=\E[%p1%d q:Se=\E[2 q'

      # Fix colors
      set -ga terminal-overrides ",xterm-256color:Tc"

			# For PI
      set -g extended-keys always
      set -g extended-keys-format csi-u
      set -as terminal-features 'xterm-kitty:extkeys'

      # Allow Kitty inline graphics (used by pi-math) to pass through tmux
      set -g allow-passthrough on
      set -ga update-environment "TERM_PROGRAM"
    '';
	};
}
