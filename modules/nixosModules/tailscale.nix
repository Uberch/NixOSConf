{ self, ... }: {
	flake.nixosModules.tailscale = { config, ... }: {
		imports = [ self.nixosModules.sops-base ];
		networking.firewall = {
			enable = true;
			trustedInterfaces = [ "tailscale0" ];
			allowPing = true;
		};
		services.tailscale = {
			enable = true;
			openFirewall = true;
			authKeyFile = config.sops.secrets.headscaleKey.path;
			extraUpFlags = [
				"--accept-dns"
				"--reset"
				# "--login-server 'https://headscale.${config.sops.placeholder.vpsIp}'"
			];
			authKeyParameters ={
				preauthorized = true;
			};
		};
	};
}
