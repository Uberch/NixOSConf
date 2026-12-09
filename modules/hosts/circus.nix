{ self, inputs, ... }: {
	flake.nixosConfigurations.circus = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			../_hardware/hardware-configuration.nix
			circus

			root
			joker
			sops-base

			inputs.home-manager.nixosModules.default

			amnezia
			bash
			broadcom
			git
			# kanata
			neovim
			networking
			stylix
			steam
			tmux
			utils
			pipewire
			pkgs
		];
	};

	flake.nixosModules.circus = { pkgs, ... }: {
		networking.hostName = "circus";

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
				autologinUser = "joker";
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
			vesktop
			prismlauncher
		];
	};
}
