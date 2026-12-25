{ config, pkgs, ... }:

{
  imports = [
    ../../base.nix
    ./hardware-configuration.nix
  ];


  boot.loader.grub = {
    enable = true;
    useOSProber = true;
    device = "/dev/sda";
    # Use provided UUIDs instead of blkid probing (required for btrfs subvolumes)
    fsIdentifier = "provided";
  };

  networking.hostName = "porter";

  system.stateVersion = "26.05";
}
