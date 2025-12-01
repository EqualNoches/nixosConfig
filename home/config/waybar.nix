{ config, pkgs, ... }:

let
  colors = import ./../../user/colors.nix {};
  theme = import ./../../user/theme.nix {};
in
{
  programs.waybar = {
    enable = true;
    package = pkgs.waybar;
    
    settings = [{
      layer = "top";
      position = "top";
      margin-top = 5;
      margin-bottom = 0;
      
      modules-left = [ "hyprland/workspaces" "hyprland/window" ];
      modules-center = [ "clock" ];
      
      # --- ORDEN CAMBIADO AQUÍ ---
      # 1. Volumen (pulseaudio)
      # 2. Stats (cpu, memory, language)
      # 3. Resto (backlight, network, etc.)
      modules-right = [ 
        "pulseaudio" 
        "cpu" 
        "memory" 
        "hyprland/language" 
        "backlight" 
        "network" 
        "bluetooth" 
        "battery" 
        "tray" 
      ];

      # --- Workspaces ---
      "hyprland/workspaces" = {
        format = "{icon}";
        format-icons = {
          "1" = "1"; "2" = "2"; "3" = "3"; "4" = "4"; "5" = "5";
          "default" = ""; "urgent" = "";
        };
        on-click = "activate";
        persistent-workspaces = { "*" = 5; };
      };

      "hyprland/window" = {
        format = "{}";
        max-length = 30;
        separate = true;
      };

      "clock" = {
        format = " {:%H:%M}";
        tooltip-format = "<big>{:%Y-%m-%d %H:%M}</big>";
      };

      # --- HARDWARE ---
      "cpu" = {
        interval = 5;
        format = "{usage}% ";
        tooltip = true;
      };

      "memory" = {
        interval = 10;
        format = "{percentage}% ";
        tooltip-format = "{used:0.1f}G used / {total:0.1f}G total";
      };

      "hyprland/language" = {
        format = " {}";
        format-en = "US";
        format-es = "ES";
        format-intl = "INT";
        on-click = "hyprctl switchxkblayout eDP-1 next";
      };

      # --- MEDIA & SYSTEM ---
      "pulseaudio" = {
        format = "{volume}% {icon}";
        format-muted = " Muted";
        format-icons = { "default" = [ "" "" "" ]; };
        on-click = "pavucontrol";
      };

      "backlight" = {
        device = "intel_backlight";
        format = "{percent}% {icon}";
        format-icons = ["" "" "" "" "" "" "" "" ""];
        on-scroll-up = "brightnessctl set +5%";
        on-scroll-down = "brightnessctl set 5%-";
      };

      "network" = {
        format-wifi = "{essid} ({signalStrength}%) ";
        format-ethernet = " Ethernet";
        format-disconnected = "󰌙";
        tooltip-format = "{ifname} via {gwaddr}";
        on-click = "nm-connection-editor";
      };

      "bluetooth" = {
        format = " {status}";
        format-off = ""; 
        format-on = "";
        format-connected = " {device_alias}";
        on-click = "blueman-manager";
      };

      "battery" = {
        format = "{capacity}% {icon}";
        format-charging = "{capacity}% ";
        format-plugged = "{capacity}% ";
        format-icons = [ "" "" "" "" "" ];
        states = { warning = 30; critical = 15; };
      };

      "tray" = { icon-size = 16; spacing = 10; };
    }];

    style = ''
      @define-color background ${colors.css.rgb "background"};
      @define-color foreground ${colors.css.rgb "foreground"};
      @define-color comment    ${colors.css.rgb "comment"};
      @define-color selection  ${colors.css.rgb "selection"};
      @define-color cyan       ${colors.css.rgb "cyan"};
      @define-color green      ${colors.css.rgb "green"};
      @define-color orange     ${colors.css.rgb "orange"};
      @define-color pink       ${colors.css.rgb "pink"};
      @define-color purple     ${colors.css.rgb "purple"};
      @define-color red        ${colors.css.rgb "red"};
      @define-color yellow     ${colors.css.rgb "yellow"};

      * {
        font-family: "${theme.fonts.families.ui}", "${theme.fonts.families.symbol}";
        font-size: ${toString theme.fonts.sizes.default}px;
        font-weight: 600;
      }

      #waybar {
        background-color: transparent;
        color: @foreground;
      }

      .modules-left, .modules-center, .modules-right {
        background-color: @background;
        border: 2px solid @selection;
        border-radius: 20px;
        padding: 0 15px;
        margin: 0 5px;
      }

      #workspaces button {
        color: @comment;
        background: transparent;
        padding: 0 4px;
        margin: 4px 2px;
        border-radius: 10px;
        transition: all 0.3s ease;
      }
      
      #workspaces button.active {
        color: @background;
        background-color: @purple;
        padding: 0 8px;
      }

      #workspaces button.urgent {
        color: @background;
        background-color: @red;
      }

      #window { color: @pink; margin-left: 10px; }
      #clock { color: @cyan; margin: 0 5px; }
      
      /* --- Estilos Ajustados --- */
      #pulseaudio { color: @pink; margin: 0 8px; }
      #cpu { color: @purple; margin: 0 8px; }
      #memory { color: @orange; margin: 0 8px; }
      #language { color: @cyan; margin: 0 8px; }
      
      #backlight { color: @yellow; margin: 0 8px; }
      #network { color: @green; margin: 0 8px; }
      #network.disconnected { color: @red; }
      #bluetooth { color: @cyan; margin: 0 8px; }
      #battery { color: @yellow; margin: 0 8px; }
      #tray { margin-left: 10px; }
    '';
  };

  home.packages = with pkgs; [
    nerd-fonts.fira-code
    brightnessctl
  ];
}