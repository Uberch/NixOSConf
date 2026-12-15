{ inputs, ... }: {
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
					inputs.proton-lmdb.packages."x86_64-linux".default
				] ;
			};
			gamemode.enable = true;
		};
	};
}
