{ inputs, ... }: {
	flake.nixosModules = {
		amnezia = { pkgs, ... }: {
			environment.systemPackages = with inputs.unstable.outputs.legacyPackages."x86_64-linux"; [
				amneziawg-tools
				amneziawg-go
				iptables
				iproute2
			];

			programs.amnezia-vpn = {
				enable = true;
				package = inputs.unstable.outputs.legacyPackages."x86_64-linux".amnezia-vpn;
			};

			systemd.services.AmneziaVPN.path = with pkgs; [
				iptables
				iproute2
				gawk
				procps
				sudo
			];
		};

		throne = {
			programs.throne = {
				enable = true;
				tunMode.enable = true;
			};
		};
	};
}
