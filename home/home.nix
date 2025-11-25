{ config, pkgs, lib, hostname, ... }:
let
  profile = import ./../user/profile.nix {};
  ispersonal-laptop = hostname == "personal-laptop";
  isequalnoches = hostname == "equalnoches";
in {
  imports = [
    ./config
  ];

  # Install applications
  home.packages = with pkgs; [
    xfce.thunar
    neovide
    brave
    imv
    cmus
    unstable.ferdium
    signal-desktop
    bitwarden-desktop
    libsForQt5.kdenlive
    qpwgraph
    vscode
    flacon
    freac
    audacity
    supersonic
    onlyoffice-desktopeditors
    protonvpn-gui
    obsidian
    obs-studio
    dbeaver-bin
    insomnia
    qalculate-gtk
  ];

  home.username = "${profile.user}";
  home.homeDirectory = "/home/${profile.user}";
  home.stateVersion = "${profile.nixos-version}";
  programs.home-manager.enable = true;
}
