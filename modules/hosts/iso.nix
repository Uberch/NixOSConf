# WIP
{ self, inputs, ... }: {
	flake.nixosConfigurations.iso = inputs.nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = {
			inherit inputs;
		};
		modules = with self.nixosModules; [
			iso
			inputs.disko.nixosModules.disko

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

	flake.nixosModules.iso = { pkgs, ... }: {
		imports = [
			self.diskoConfigurations.iso
		];

		networking.hostName = "iso";
		system.stateVersion = "26.11";

		environment.systemPackages = [
			pkgs.disko
		];

		disko.enableConfig = false;
		fileSystems = {
			"/" = {
				device = "none";
				fsType = "tmpfs";
				options = [ "defaults" "size=8G" "mode=755" ];
			};
			"/boot" = {
				device = "/dev/disk/by-partlabel/disk-main-ESP";
				fsType = "vfat";
				options = [ "umask=0077" ];
			};
			"/nix" = {
				device = "/dev/disk/by-partlabel/disk-main-root";
				fsType = "ext4";
				neededForBoot = true;
				options = [ "noatime" "nodiratime" "commit=60" ];
			};
			"/home" = {
				device = "/nix/persist/home";
				fsType = "none";
				options = [ "bind" ];
			};
		};

		boot = {
			loader = {
				systemd-boot.enable = true;
				efi = {
					canTouchEfiVariables = false;
					efiSysMountPoint = "/boot/efi";
				};
			};
			initrd.availableKernelModules = [ 
				"xhci_pci"
				"uhci_hcd"
				"ehci_pci"
				"usb_storage"
				"uas"
				"sd_mod"
			];
		};

		services = {
			journald.settings.Journal = {
				Storage = "volatile";
			};
			getty.autologinUser = "nixos";
			xserver.xkb = {
				layout = "us";
				variant = "";
			};
		};

		swapDevices = [ ];

		security = {
			sudo = {
				enable = true;
				extraRules = [{
					users = [ "nixos" ];
					commands = [{
						command = "ALL";
						options = [ "NOPASSWD" ];
					}];
				}];
			};
			polkit = {
				enable = true;
				extraConfig = ''
					addRule(function(action, subject) {
						if (subject.isInGroup("wheel")) {
							return polkit.Result.YES;
						}
					});
				'';
			};
		};
		users.users.nixos = {
			name = "nixos";
			description = "Live ISO user";
			isNormalUser = true;
			extraGroups = [
				"wheel"
				"networkmanager"
			];
		};
		programs.bash = {
			enable = true;
			shellAliases = {
				v = "nvim";
				c = "clear";
				ll = "ls -la";
				rg = "ranger";
				sdn = "systemctl poweroff";
				rbt = "reboot";
				g = "git";
				t = "tmux";
			};
			interactiveShellInit = ''
				set -o vi
			'';
		};
	};
}

