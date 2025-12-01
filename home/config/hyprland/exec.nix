{ lib, hostname, ... }: 
let
  ispersonal-laptop = hostname == "personal-laptop";
in{
  wayland.windowManager.hyprland.settings = {
    exec-once = [
      "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
      "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
      "systemctl --user start hyprpolkitagent"
      "swaync"
      "clipse -listen"
      "hyprpaper"
      "hypridle"
      "swayosd-server"
      "nextcloud --background"
      "pypr"
      "emacs --daemon"
      "ssww --daemon"
    ] ++ lib.optionals ispersonal-laptop [
      "snx-rs-gui"
    ];
    exec = [
      "pidof kanshi && kill -1 $(pidof kanshi) || kanshi"
    ];
  };
}