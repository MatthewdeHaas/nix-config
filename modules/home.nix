{ pkgs, lib, user, ... }:

{

	imports = [
		./neovim.nix
		./zsh.nix
		./kitty.nix
		./tmux.nix
		./git.nix
		./eza.nix
		# ./zathura.nix
		./tex.nix
		./jj.nix
		./pi.nix
	];


	# Markdown preview fork for alphatab
	nixpkgs.overlays = [ (import ../overlays/markdown-preview-fork.nix) ];

	home.username = user;
	home.homeDirectory = 
		if pkgs.stdenv.hostPlatform.isDarwin
		then "/Users/${user}"
		else "/home/${user}";
	home.stateVersion = "23.11";

	# Global packages
	home.packages = with pkgs; [
		nerd-fonts.jetbrains-mono
		# Core CLI tools
		bat
		fzf
		ripgrep
		fd
		fastfetch
		pstree
		watch
		fswatch
		pandoc
		pass

		# Languages + Runtimes
		pnpm
		bun
		python314
		uv
		R
		solc

		# Development Tools
		gh
		gcc

		# Security/Secrets
		gnupg
		(if pkgs.stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gnome3)

		# Cloud Infrastructure
		doctl
		kubo

		# Media Tools
		ffmpeg
		mpv
		# zathura  # temporarily disabled — appstream build broken on macOS in current nixpkgs
		poppler
		ghostscript
		tesseract
	] ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
		bluetui
		protonvpn-cli
		protonvpn-gui
	];
		
  nixpkgs.config.allowUnfree = true;
  programs.claude-code = {
    enable = true;
    package = pkgs.claude-code;
  };
		

	# Security/Secrets manager
	services.gpg-agent = {
		enable = true;
		defaultCacheTtl = 1800;
		pinentry.package = 
			if pkgs.stdenv.hostPlatform.isDarwin
			then pkgs.pinentry_mac
			else pkgs.pinentry-gnome3;
	};

	targets.darwin.linkApps.enable = false;
	targets.darwin.copyApps.enable = pkgs.stdenv.hostPlatform.isDarwin;

}
