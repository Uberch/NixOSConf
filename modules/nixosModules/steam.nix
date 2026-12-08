_: {
	flake.nixosModules.steam = { pkgs, ... }: {
		programs = {
			steam = {
				enable = true;
				gamescopeSession.enable = false;
				extraCompatPackages = with pkgs; [
					proton-ge-bin
				] ;
			};
			gamemode.enable = true;
		};
	};
}
