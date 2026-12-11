_: {
	flake.nixosModules.steam = { pkgs, ... }: {
		environment.systemPackages = [
			pkgs.mangohud
		];
		programs = {
			steam = {
				enable = true;
				gamescopeSession.enable = true;
				extraCompatPackages = with pkgs; [
					proton-ge-bin
				] ;
			};
			gamemode.enable = true;
		};
	};
}
