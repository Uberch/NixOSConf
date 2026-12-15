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
			{
				name = "minecraft";
				"match:class" = "org.prismlauncher.PrismLauncher";
				workspace = "5 silent";
				fullscreen = "on";
			}
			{
				name = "amnezia";
				"match:class" = "";
				workspace = "6 silent";
				fullscreen = "off";
			}
			{
				name = "throne";
				"match:class" = "Throne";
				workspace = "6 silent";
				fullscreen = "on";
			}
			{
				name = "term";
				"match:class" = "kitty";
				workspace = "7";
				fullscreen = "on";
			}
		];
	};
}
