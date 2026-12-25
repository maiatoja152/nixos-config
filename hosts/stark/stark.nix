{ config, pkgs, ... }:

{
  imports = [
    ../../base.nix
    ./hardware-configuration.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "stark";

  system.stateVersion = "26.11";
}
