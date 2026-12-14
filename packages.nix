{ config, pkgs, ... }:

{
  programs.dux-shell.enable = true;
  programs.niri.enable = true;
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = config.users.users."jacob".home;
  };
  programs.dux-search = {
    enable = true;
    systemd.enable = true;
  };
  programs.dux-files = {
    enable = true;
    portal.enable = true;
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
  virtualisation.docker.enable = true;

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
    obs-studio
    heroku
    papers
    bitwarden-cli
    pandoc
    texliveFull
    librsvg
    termdown
  ]
  packageGroups;
}
