# Disko configuraitons
Here lie several disko configurations used for eliminating
need in imperative (ew) partition of disks on installation.
At the moment it has 4 configurations:

## Basic
Most basic setup: 256 Mb for boot partition,
and all other disk is `ext4` filesystem mounted on `/`.

## Swap
Basic setup (as above) but with 8 Gb swap partition.

## Circus
Two-disk configuration: basic setup (without swap) for one disk,
and second disk completely for `/home` directory.

## Iso
**WIP**.
Trying to make a flash USB media into working nixos installation,
because it is cool and I want to have several different ISO images
on it to be able to install/repair different OS's.
