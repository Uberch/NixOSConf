{ self, ... }: {
	flake.homeModules.hyprlandDesk = { lib, ... }: {
		imports = with self.homeModules; [
			hyprland
			hyprInputGame
		];

		programs.waybar.settings.mainBar.output = lib.mkForce [
			"HDMI-A-1"
		];

		wayland.windowManager.hyprland.settings = {
			cursor.hide_on_key_press = lib.mkForce false;
			exec-once = lib.mkForce [
				"hyprlock -q --immediate-render"
				"Telegram"
				"firefox"
				"steam"
				"[workspace 5 silent] AmneziaVPN"
				"[workspace 5 silent] Throne"
				"vesktop"
			];

			monitor = [
				"HDMI-A-1, 1920x1080@144, 0x0, 1"
			];

			workspace = [
				"1, monitor:HDMI-A-1, default:true"
				"2, monitor:HDMI-A-1"
				"3, monitor:HDMI-A-1"
				"4, monitor:HDMI-A-1"
				"5, monitor:HDMI-A-1"
				"6, monitor:HDMI-A-1"
				"7, monitor:HDMI-A-1"
				"8, monitor:HDMI-A-1"
				"9, monitor:HDMI-A-1"
				"10, monitor:HDMI-A-1"
			];
		};

		programs.hyprlock.settings = let
			monitor = "HDMI-A-1";
		in {
			image.monitor = lib.mkForce monitor;
			input-field.monitor = lib.mkForce monitor;
			lable = lib.mkForce [
				{
					inherit monitor;
					text = "$LAYOUT";
					text_align = "center";
					color = "$on_surface";
					font_size = 20;
					font_family = "Fira Semibold";
					position = "-100, 60";
					halign = "right";
					valign = "bottom";
					shadow_passes = 5;
					shadow_size = 10;
				}
				{
					inherit monitor;
					text = "cmd[update:1000] echo \"$TIME\"";
					text_align = "center";
					color = "$on_surface";
					font_size = 20;
					font_family = "Fira Semibold";
					position = "-100, 120";
					halign = "right";
					valign = "bottom";
					shadow_passes = 5;
					shadow_size = 10;
				}
			];
		};
	};
}
