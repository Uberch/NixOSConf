{ self, inputs, ... }: {
	flake.nixosConfigurations.circus = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			../_hardware/hardware-configuration.nix
			circus

			root
			joker
			sops-base

			inputs.home-manager.nixosModules.default

			throne

			bash
			broadcom
			git
			kanata
			neovim
			networking
			stylix
			steam
			tailscale
			tmux
			utils
			pipewire
			pkgs
		];
	};

	flake.nixosModules.circus = { pkgs, lib, ... }: {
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

		systemd.services.kanata-homeMods = {
			wantedBy = lib.mkForce [ ];
		};

		hardware = {
			graphics.enable = true;
			nvidia = {
				open = false;
				branch = "stable";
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
