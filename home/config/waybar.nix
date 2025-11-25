{ config, pkgs, ... }:

let
  # --- Importar nuestros archivos de configuración ---
  colors = import ./../../user/colors.nix {};
  theme = import ./../../user/theme.nix {};
in
{
  # --- Habilitar Waybar ---
  programs.waybar = {
    enable = true;
    package = pkgs.waybar;
    
    # --- Configuración (JSON) ---
    settings = [{
      layer = "top";
      position = "top";
      height = 38;

      # --- Orden de los Módulos ---
      modules-left = [ "hyprland/workspaces" "hyprland/window" ];
      modules-center = [ "clock" ];
      modules-right = [ "pulseaudio" "network" "bluetooth" "battery" "tray" ];

      # --- Configuración de Módulos Individuales ---
      "hyprland/workspaces" = {
        format = "{icon}";
        format-icons = {
          "1" = "1";
          "2" = "2";
          "3" = "3";
          "4" = "4";
          "5" = "5";
          "default" = "";
          "urgent" = "";
        };
        on-click = "activate";
        persistent-workspaces = {
          "*" = 5;
        };
      };

      "hyprland/window" = {
        format = "{}";
        max-length = 25;
        separate = true;
      };

      "clock" = {
        format = " {:%H:%M}";
        tooltip-format = "<big>{:%Y-%m-%d %H:%M}</big>";
      };

      "pulseaudio" = {
        format = "{volume}% {icon}";
        format-muted = " Muted";
        format-icons = {
          "default" = [ "" "" "" ];
        };
        on-click = "pavucontrol";
      };

      "network" = {
        format-wifi = "{signalStrength}% ";
        format-ethernet = "";
        format-disconnected = "󰌙 Desconectado";
        on-click = "nm-connection-editor";
      };

      "bluetooth" = {
        format = " {status}";
        format-off = " Apagado";
        format-on = " Encendido";
        format-connected = " {device_alias}";
        on-click = "blueman-manager";
      };

      "battery" = {
        format = "{capacity}% {icon}";
        format-charging = "{capacity}% ";
        format-plugged = "{capacity}% ";
        format-icons = [ "" "" "" "" "" ];
        states = {
          warning = 30;
          critical = 15;
        };
      };

      "tray" = {
        icon-size = 18;
        spacing = 10;
      };
    }];

    # --- Estilo (CSS) ---
    style = ''
      /* --- Importar Colores de Dracula --- */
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

      /* --- Estilo Principal --- */
      * {
        font-family: "${theme.fonts.families.ui}", "${theme.fonts.families.symbol}";
        font-size: ${toString theme.fonts.sizes.default}px;
        font-weight: 500;
      }

      #waybar {
        background-color: @background;
        color: @foreground;
        border-radius: 12px;
        margin: 6px 8px;
      }

      #workspaces, #clock, #pulseaudio, #network, #bluetooth, #battery, #tray, #window {
        padding: 4px 12px;
        margin: 4px 0;
      }

      #workspaces button {
        color: @comment;
        background-color: transparent;
        border: none;
        padding: 0 5px;
        margin: 0 2px;
        border-radius: 8px;
      }
      
      #workspaces button.active {
        color: @purple;
        background-color: @selection;
      }

      #workspaces button.persistent {
        color: @comment;
      }

      #workspaces button.urgent {
        color: @background;
        background-color: @red;
      }

      #window {
        color: @comment;
      }

      #clock {
        color: @cyan;
      }

      #pulseaudio {
        color: @pink;
      }

      #network {
        color: @green;
      }
      #network[state="disconnected"] {
        color: @red;
      }

      #bluetooth {
        color: @cyan;
      }
      #bluetooth.off, #bluetooth.disabled {
        color: @comment;
      }

      #battery {
        color: @yellow;
      }
      #battery.charging, #battery.plugged {
        color: @green;
      }
      #battery.warning {
        color: @orange;
      }
      #battery.critical {
        color: @red;
      }
    '';
  };

  # --- Paquetes (ACTUALIZADO PARA NIXOS UNSTABLE/24.11) ---
  home.packages = with pkgs; [
    nerd-fonts.fira-code  # <--- Esta es la nueva forma de instalarlo
  ];
}