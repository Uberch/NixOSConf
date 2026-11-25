# NixOS Configuration

## Note
If command contains something enclosed in angle brackets,
substitute it with desired value:
```bash
# Will fail since there is no '<hostname>' in configuration outputs
nix build .#<hostname>
# Will build circus configuration
nix build .#circus
```

## Building iso image

```bash
nix build .#iso
```
After iso file builded, plug in USB drive and find its name with `lsblk`

Ensure it is unmounted
```bash
sudo umount /dev/sdX*
```

And copy iso to the flash drive to obtain bootable drive
```bash
sudo dd bs=4M conv=fsync \
    oflag=direct status=progress \
    if=<path-to-image> of=/dev/sdX
```

## Installing along with nixos from Bootable USB

Clone configuration repo:
```bash
git clone https://github.com/Uberch/NixOSConf
cd NixOSConf
```

Check disk names with `lsblk`, remember path to right device
and run disko to format the disk:
```bash
disko -m disko -f .#<disko_config> --argstr dev1 <path_to_device>
```
For two-disk setups:
```bash
disko -m disko -f .#<disko_config> --argstr dev1 <path_to_main_device> --argstr dev2 <path_to_second_device>
```

Generate configuration for hardware:
```bash
sudo nixos-generate-config \
    --root /mnt \
    --dir modules/_hardware
```

Install desired configuration:
```bash
sudo nixos-install --flake .#<hostname>
```
