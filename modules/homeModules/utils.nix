{ self, inputs, ... }: {
	flake.homeModules.utils = { pkgs, ... }: {
		home.packages = with pkgs; [
			pavucontrol
			brightnessctl
			playerctl
			# Nerd Fonts (Recommended for icons/terminals)
			nerd-fonts.fira-code
			nerd-fonts.droid-sans-mono
			nerd-fonts.hack
			
			# Standard fonts
			noto-fonts
			noto-fonts-color-emoji
			font-awesome
			
			thunderbird
		];
		fonts.fontconfig.enable = true;

		services = {
			batsignal = {
				enable = true;
				extraArgs = [
					"-p"
					"-f 80"
					"-F 'Hare kachat'"
					"-w 20"
					"-W 'Smotri'"
					"-c 10"
					"-C 'Alo Danya'"
					"-d 5"
					"-D 'DEBECH'"
					"-m 60"
				];
			};
			mako = {
				enable = true;
				settings = {
					layer = "overlay";
					"default-timeout" = 5000;
					"ignore-timeout" = 1;
				};
			};
		};
	};
}
