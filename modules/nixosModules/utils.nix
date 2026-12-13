{ self, ... }: {
	flake.nixosModules = {
		utils = { pkgs, lib, ...}: {
			imports = [ self.nixosModules.experimental ];
			services.dbus.implementation = "dbus";

			hardware.graphics = let
				hyprPkgs = self.inputs.hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
			in {
				enable = true;
				enable32Bit = true;
				package = lib.mkForce hyprPkgs.mesa;
				package32 = lib.mkForce hyprPkgs.pkgsi686Linux.mesa;
			};

			time.timeZone = "Europe/Moscow";
			i18n.defaultLocale = "en_US.UTF-8";
			i18n.extraLocaleSettings = {
				LC_ADDRESS = "ru_RU.UTF-8";
				LC_IDENTIFICATION = "ru_RU.UTF-8";
				LC_MEASUREMENT = "ru_RU.UTF-8";
				LC_MONETARY = "ru_RU.UTF-8";
				LC_NAME = "ru_RU.UTF-8";
				LC_NUMERIC = "ru_RU.UTF-8";
				LC_PAPER = "ru_RU.UTF-8";
				LC_TELEPHONE = "ru_RU.UTF-8";
				LC_TIME = "ru_RU.UTF-8";
			};

			environment.systemPackages = with pkgs; [
				man-pages
				man-pages-posix
			];

			documentation = {
				enable = true;
				dev.enable = true;
				man.enable = true;
			};

			nix = {
				gc = {
					automatic = true;
					dates = "daily";
					options = "--delete-older-than 28d";
					randomizedDelaySec = "15m";
					persistent = true;
				};
			};

			services.logind.settings.Login = {
				HandleLidSwitch = "ignore";
				HandleLidSwitchDocked = "ignore";
				HandleLidSwitchExternalPower = "ignore";
			};
		};

		experimental = {
			nix.settings.experimental-features = [
				"nix-command"
				"flakes"
			];
		};
	};
}
