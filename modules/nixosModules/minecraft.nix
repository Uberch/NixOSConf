{ inputs, self, ... }: {
	flake.nixosModules = {
		minecraft-tfg = { pkgs, ... }: let
			server = "/srv/minecraft/tfg";
			java = pkgs.temurin-bin-17;
		in {
			users = {
				users.minecraft = {
					isSystemUser = true;
					group = "minecraft";
					home = "/srv/minecraft";
				};
				groups.minecraft = {};
			};
			networking.firewall.allowedTCPPorts = [ 10000 ];
			systemd.services.minecraft-servers-tfg = {
				description = "TerraFirmaGreg Modern";
				after = [ "network.target" ];
				wantedBy = [ "multi-user.target" ];
				
				serviceConfig = {
					User = "minecraft";
					Group = "minecraft";
					WorkingDirectory = server;
					Restart = "on-failure";
					RestartSec = "10s";
					TimeoutStopSec = "120";

					ExecStart = ''
						${java}/bin/java \
							-Xmx8G -Xms1024M \
							-jar minecraft_server.jar \
							nogui
					'';
				};
			};
		};

		minecraft-matcha = { pkgs, ... }: {
			imports = [
				self.nixosModules.minecraft-basic
			];
			services.minecraft-servers.servers.matcha = let
				datapack = pkgs.fetchzip {
					url = "https://cdn.modrinth.com/data/QI0EmgZ1/versions/E9rngRfK/Matcha_Flavoured_1_12.zip";
					sha512 = "sha512-mG43oLYqsmbdQeBttPWHlb0iJAlb8ARVHh9WWgO6NTqI0/zB6gnMcAO2y7YKNn7pmDrGIys6Tk0ciM7ukKCPtA==";
					stripRoot = false;
				};
			in {
				enable = true;
				package = pkgs.vanillaServers.vanilla-26_2;
				symlinks = {
					"world/datapacks/matcha" = datapack;
				};
				operators."Uber__" = {
					level = 3;
					uuid = "27459327-76e3-3267-9656-08ca5ff01aba";
				};
				serverProperties = {
					server-ip = "0.0.0.0";
					server-port = 10000;
					motd = "Matcha flavoured datapack";
					difficulty = 1;
					gamemode = 0;
					max-players = 1;
					online-mode = false;
					"pause-when-empty-seconds" = 10;
					"level-name" = "world";
				};
			};
		};

		minecraft-basic = {
			imports = [
				inputs.nix-minecraft.nixosModules.minecraft-servers
			];
			nixpkgs.overlays = [
				inputs.nix-minecraft.overlay
				inputs.nix-minecraft-forge.overlays.forge-servers
			];

			services.minecraft-servers = {
				enable = true;
				eula = true;
				openFirewall = true;
			};
		};
	};
}
