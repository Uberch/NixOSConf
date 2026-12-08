{ self, inputs, ... }: {
	flake.nixosConfigurations.circus = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			../_hardware/hardware-configuration.nix
			circus

			root
			uber
			sops-ssh

			inputs.home-manager.nixosModules.default

			amnezia
			bash
			git
			kanata
			neovim
			networking
			stylix
			steam
			tmux
			utils
			pipewire
		];
	};

	flake.nixosModules.circus = { pkgs, ... }: {
		networking.hostName = "circus";
		# Bootloader.
		boot.loader = {
			systemd-boot.enable = true;
			efi.canTouchEfiVariables = true;
		};

		services = {
			xserver = {
				videoDrivers = [ "nvidia" ];
				xkb = {
					layout = "us,ru";
					variant = ",";
				};
			};
			getty = {
				autologinUser = "uber";
				autologinOnce = true;
			};
		};
		hardware = {
			graphics.enable = true;
			nvidia = {
				modesetting.enable = true;
				open = false;
				nvidiaSettings = true;
			};
		};

		system.stateVersion = "26.11";

		environment.systemPackages = with pkgs; [
			firefox-bin
			vesctop
			prismlauncher
		];
	};
}
