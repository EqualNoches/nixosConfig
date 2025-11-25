{ lib, hostname, ... }:
let
  ispersonal-laptop = hostname == "personal-laptop";
in {
  imports = [
    ./dconf.nix
    ./printer.nix
    ./backbone.nix
  ] ++ lib.optionals ispersonal-laptop [
    ./evolution.nix
  ];
}