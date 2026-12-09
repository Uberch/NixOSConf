_: {
	flake.homeModules.hyprWindowrules = {
		wayland.windowManager.hyprland.settings.windowrule = [
			{
				name = "firefox";
				"match:class" = "firefox";
				workspace = 2;
				fullscreen = "off";
				silent = "on";
			}
			{
				name = "thunderbird";
				"match:class" = "thunderbird";
				workspace = 4;
				fullscreen = "on";
				silent = "on";
			}
		];
	};
}
