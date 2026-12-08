_: {
	flake.diskoConfigurations.iso = {
		disko.devices.disk.main = {
			imageSize = "8G";
			type = "disk";
			content = {
				type = "gpt";
				partitions = {
					ESP = {
						priority = 1;
						name = "ESP";
						size = "512M";
						type = "EF00";
						content = {
							type = "filesystem";
							format = "vfat";
							mountpoint = "/boot/efi";
							mountOptions = [ "umask=0077" ];
						};
					};
					root = {
						name = "root";
						size = "100%";
						content = {
							type = "filesystem";
							format = "ext4";
							mountpoint = "/";
							mountOptions = [ "noatime" "nodiratime" "commit=60" ];
						};
					};
				};
			};
		};
	};
}
