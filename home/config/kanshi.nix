{ pkgs, ... }: 
let
  theme = import ./../../user/theme.nix {};
in {
  services.kanshi = {
    enable = true;
    package = pkgs.kanshi;
    settings = [
      {
        # This profile is for when only the laptop's internal display is active.
        # It uses the full resolution of your Dell XPS 15 display.
        profile.name = "laptop";
        profile.exec = [
          "hyprctl keyword monitor eDP-1, 1920x1200@60, 0x0, 1"
        ];
        profile.outputs = [
          { criteria = "eDP-1"; }
        ];
      }
      # {
      #   # This is an example for a dual monitor setup.
      #   # To use it, you need to find out the name of your external monitor.
      #   # 1. Connect your external monitor.
      #   # 2. Run `hyprctl monitors` in a terminal.
      #   # 3. Replace "YOUR_EXTERNAL_MONITOR" with the name of your monitor (e.g., DP-1, HDMI-A-1).
      #   # 4. Adjust the resolution and position as needed.
      #   # 5. Uncomment this whole section.
      #   profile.name = "home-example";
      #   profile.exec = [
      #     "hyprctl keyword monitor eDP-1, 3456x2160@60, 0x0, 1"
      #     "hyprctl keyword monitor YOUR_EXTERNAL_MONITOR, 1920x1080@60, 3456x0, 1"
      #   ];
      #   profile.outputs = [
      #     { criteria = "eDP-1"; }
      #     { criteria = "YOUR_EXTERNAL_MONITOR"; }
      #   ];
      # }
    ];
  };
}
