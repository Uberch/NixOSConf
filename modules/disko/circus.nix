_: {
	flake.diskoConfigurations.circus = { dev1 ? "/dev/vda", dev2 ? "/dev/vda", ... }: {
		disko.devices.disk = {
			main = {
				device = dev1;
				type = "disk";
				content = {
					type = "gpt";
					partitions = {
						ESP = {
							type = "EF00";
							size = "512M";
							content = {
								type = "filesystem";
								format = "vfat";
								mountpoint = "/boot";
								mountOptions = [ "umask=0077" ];
							};
						};

						root = {
							size = "100%";
							content = {
								type = "filesystem";
								format = "ext4";
								mountpoint = "/";
							};
						};
					};
				};
			};

			storage = {
				device = dev2;
				type = "disk";
				content = {
					type = "gpt";
					partitions = {
						home = {
							size = "100%";
							content = {
								type = "filesystem";
								format = "ext4";
								mountpoint = "/home";
								mountOptions = [ "nofail" ];
							};
						};
					};
				};
			};
		};
	};
}
