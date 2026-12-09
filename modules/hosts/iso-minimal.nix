{ self, inputs, ... }: {
	flake.nixosConfigurations.iso-minimal = inputs.nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = {
			inherit inputs;
		};
		modules = with self.nixosModules; [
			bash
			broadcom
			git
			pkgs
			kanata
			neovim
			networking
			tmux
			experimental
		];
	};
}

