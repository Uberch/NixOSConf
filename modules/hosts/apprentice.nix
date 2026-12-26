{ self, inputs, ... }: {
	flake.nixosConfigurations.apprentice = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			../_hardware/hardware-configuration.nix
			apprentice

			root
			uber
			sops-ssh

			inputs.home-manager.nixosModules.default

			throne

			bash
			bluetooth
			git
			pkgs
			kanata
			neovim
			networking
			stylix
			steam
			# tailscale
			tmux
			utils
			pipewire

			ollama
		];
	};

	flake.nixosModules.apprentice = { pkgs, ... }: {
		networking.hostName = "apprentice";
		# Bootloader.
		boot.loader = {
			systemd-boot.enable = true;
			efi.canTouchEfiVariables = true;
		};

		# Configure keymap in X11
		services = {
			xserver.xkb = {
				layout = "us";
				variant = "";
			};
			getty = {
				autologinUser = "uber";
				autologinOnce = true;
			};
		};

		system.stateVersion = "25.05";

		environment.systemPackages = with pkgs; [
			firefox-bin
			discord

			vscode
			stack
		];
	};
}
