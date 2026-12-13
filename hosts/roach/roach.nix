{ config, pkgs, ... }:

{
  imports = [
    ../../base.nix
    ./hardware-configuration.nix
  ];

  boot.loader.grub.device = "/dev/nvme0n1";
  # Use provided UUIDs instead of blkid probing (required for btrfs subvolumes)
  boot.loader.grub.fsIdentifier = "provided";

  networking.hostName = "roach";

  fileSystems = {
    "/mnt/tank" = {
        device = "172.20.20.22:/mnt/tank";
        fsType = "nfs";
        options = [ "x-systemd.automount" "noauto" ];
    };
  };
  boot.supportedFilesystems = [ "nfs" ];
}
