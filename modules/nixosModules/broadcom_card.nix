_: {
	flake.nixosModules.broadcom = { config, ... }: {
		nixpkgs.config.permittedInsecurePackages = [
			"broadcom-sta-6.30.223.271-63-6.18.67"
		];

		boot = {
			extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
			kernelModules = [ "wl" ];
		};
	};
}
