{ ... }: let
  user = "equalnoches";                       # username
  fullname = "Edward Diaz";             # your fullname
  email = "edward.isaacdiaz@gmail.com";          # email
  timezone = "America/Santo_Domingo"; # time zone
  defaultlocale = "en_US.UTF-8";
  extralocale = "en_US.UTF-8";
  nixos-version = "25.05";            # nixos version
  layout = "us";                      # layout language
  terminal = "kitty";
in {
  inherit user;
  inherit email;
  inherit fullname;
  inherit timezone;
  inherit defaultlocale;
  inherit extralocale;
  inherit nixos-version;
  inherit layout;
  inherit terminal;
}