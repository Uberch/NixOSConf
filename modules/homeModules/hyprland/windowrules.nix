_: {
	flake.homeModules.hyprWindowrules = {
		wayland.windowManager.hyprland.settings.windowrule = [
			{
				name = "telegram";
				"match:class" = "org.telegram.desktop";
				workspace = "1 silent";
				fullscreen = "off";
			}
			{
				name = "firefox";
				"match:class" = "firefox";
				workspace = "2 silent";
				fullscreen = "off";
			}
			{
				name = "discord";
				"match:class" = "vesktop";
				workspace = "3 silent";
				fullscreen = "on";
			}
			{
				name = "thunderbird";
				"match:class" = "thunderbird";
				workspace = "4 silent";
				fullscreen = "on";
			}
			{
				name = "steam";
				"match:class" = "steam";
				workspace = "4 silent";
				fullscreen = "on";
			}
		];
	};
}
