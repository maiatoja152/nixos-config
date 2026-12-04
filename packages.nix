{ config, pkgs, ... }:

{
  programs.dms-shell.enable = true;
  programs.niri.enable = true;
  services.greetd = {
    enable = true;
    restart = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        user = "greeter";
	command = "${pkgs.lib.getExe pkgs.tuigreet} --cmd niri-session";
      };
    };
  };
  programs.git = {
    enable = true;
    config = {
      init.defaultBranch = "main";
      user.name = "Jacob Maiato";
      user.email = "jacob@jacobmaiato.com";
    };
  };
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  virtualisation.virtualbox.host.enable = true;

  environment.systemPackages = with pkgs; let
    packageGroups = [
      # qutebrowser
      [ qutebrowser python314Packages.adblock ]
      # Neovim plugin dependencies and stuff
      [ luarocks tree-sitter nodejs ripgrep fd gcc unzip cargo gnumake ]
    ];
  in
  builtins.foldl' (accumulator: x: accumulator ++ x)
  [
    kitty
    anki
    fuzzel
    stow
    calibre
    thunderbird
    transmission_4
    vlc
    libreoffice
    chromium
    firefox
    yazi
    vimix-cursors
    wl-clipboard
    naps2
    uv
    python314
  ]
  packageGroups;
}
