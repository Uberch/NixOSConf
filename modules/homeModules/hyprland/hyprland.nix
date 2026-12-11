{ self, inputs, ... }: {
	flake.homeModules.hyprland = { pkgs, ... }: {
		imports = with self.homeModules; [
			hyprLock
			hyprPaper
			hyprShot
			hyprInput
			hyprKeymaps
			hyprMisc
			hyprWaybar
			hyprWindowrules
			rofi
			utils
		];
		home.packages = with pkgs; [
			brightnessctl
			playerctl
			telegram-desktop
		];

		programs.bash.bashrcExtra = ''
			set -o vi
			clear
			if [ "$(tty)" = "/dev/tty1" ]; then
				sleep 1
				exec start-hyprland
			fi
		'';

		wayland.windowManager.hyprland = let
			hyprPkgs = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system};
		in {
			enable = true;
			package = hyprPkgs.hyprland;
			portalPackage = hyprPkgs.xdg-desktop-portal-hyprland;
			# package = inputs.unstable.outputs.legacyPackages."x86_64-linux".hyprland;
			configType = "hyprlang";
			systemd.enable = true;
			settings = {
				general = {
					border_size = 3;
					gaps_in = 3;
					gaps_out = 7;
				};
				
				decoration.rounding = 5;

				ecosystem = {
					no_update_news = true;
					no_donation_nag = true;
				};

				exec-once = [
					"hyprlock -q --immediate-render"
					"Telegram"
					"firefox"
					"thunderbird"
					"[workspace 5 silent] AmneziaVPN"
					"[workspace 5 silent] Throne"
					"[workspace 7 silent, fullscreen] kitty"
				];

				monitor = [
					"eDP-1, preferred, 0x0, 1"
					"HDMI-A-1, preferred, 0x-1080, 1"
				];

				workspace = [
					"1, monitor:eDP-1, default:true"
					"2, monitor:eDP-1"
					"3, monitor:eDP-1"
					"4, monitor:eDP-1"
					"5, monitor:eDP-1"
					"6, monitor:HDMI-A-1"
					"7, monitor:HDMI-A-1, default:true"
					"8, monitor:HDMI-A-1"
					"9, monitor:HDMI-A-1"
					"10, monitor:HDMI-A-1"
				];
			};
		};
	};
}
