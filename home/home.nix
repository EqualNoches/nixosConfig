{ config, pkgs, lib, hostname, ... }:
let
  profile = import ./../user/profile.nix {};
  ispersonal-laptop = hostname == "personal-laptop";
  isequalnoches = hostname == "equalnoches";
in {
  imports = [
    ./config
    ./packages.nix
  ];
  

  home.username = "${profile.user}";
  home.homeDirectory = "/home/${profile.user}";
  home.stateVersion = "${profile.nixos-version}";
  programs.home-manager.enable = true;
}
