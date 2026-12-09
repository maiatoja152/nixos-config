{ config, pkgs, ... }:

{
  imports =
    [
      ./packages.nix
    ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;
  # Use provided UUIDs instead of blkid probing (required for btrfs subvolumes)
  boot.loader.grub.fsIdentifier = "provided";

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  networking.hosts = {
    # Block Reddit
    "127.0.0.1" = [ "reddit.com" "www.reddit.com" "old.reddit.com" ];
  };

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Toronto";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_CA.UTF-8";

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users."jacob" = {
    isNormalUser = true;
    description = "Jacob Maiato";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  xdg.mime = {
    enable = true;
    defaultApplications = {
      "text/http" = "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/http" =  "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/https" =  "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/about" =  "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/unknown" =  "org.qutebrowser.qutebrowser.desktop";
    };
  };

  environment.sessionVariables = {
    "TERMINAL" = pkgs.lib.getExe pkgs.kitty;
    "BROWSER" = pkgs.lib.getExe pkgs.qutebrowser;
    "NIRI_CONFIG" =
        config.users.users."jacob".home
        + "/.config/niri/hosts/"
        + config.networking.hostName
        + "/${config.networking.hostName}.kdl";
  };

  programs.ssh.knownHosts = {
    "github.com".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };

  programs.nix-ld.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";
}
