{ config, pkgs, ... }:

{
  imports = [
    ./bind.nix
  ];
  home.packages = with pkgs; [
    hyprland
    hyprpaper
    hyprpicker
    hyprlock
    hyprpolkitagent
    hyprland-qtutils
    swayosd
    mako
    wofi
    dunst
    swww
    polkit_gnome
    wl-clipboard
    cliphist
    wf-recorder
    grim
    slurp
  ];

  systemd.user.targets.hyprland-session.Unit.wants = [
    "xdg-desktop-autostart.target"
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    package = pkgs.hyprland;
    
    systemd = {
      enable = true;
      enableXdgAutostart = true;
      variables = [ "--all" ];
    };
    
    xwayland = {
      enable = true;
    };

    settings = {
      # --- NOTA: INPUT y GESTURES se movieron a layouts.nix ---
      
      cursor = {
        hide_on_touch = true;
        hide_on_key_press = true;
        inactive_timeout = 30;
      };

      misc = {
          allow_session_lock_restore = true;
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
          mouse_move_enables_dpms = true;
          enable_swallow = true;
          swallow_regex = "^(kitty)$";
          mouse_move_focuses_monitor = true;
      };
    };
  };
}