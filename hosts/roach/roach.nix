{ config, pkgs, ... }:

{
  imports = [
    ../../base.nix
    ./hardware-configuration.nix
  ];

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
