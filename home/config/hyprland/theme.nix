{ config, pkgs, ... }:

let
  # --- Importar archivos de configuración ---
  colors = import ../../../user/colors.nix {};
  theme = import ../../../user/theme.nix {}; 
  profile = import ../../../user/profile.nix {};
in
{
  # 1. PAQUETES (Van afuera, al nivel principal)
  home.packages = with pkgs; [
    waybar                # Barra de estado
    wofi                  # Lanzador
    dunst                 # Notificaciones
    swww                  # Fondos de pantalla
    networkmanagerapplet  # Icono de red
    blueman               # Icono de Bluetooth
    power-profiles-daemon # Energía
    pavucontrol           # Volumen
  ];

  # 2. HYPRLAND (Configuración)
  wayland.windowManager.hyprland = {
    enable = true;
    
    # settings: Aquí va toda la configuración lógica de Hyprland
    settings = {
      
      # --- VARIABLES ---
      "$mainMod" = "SUPER";

      # Definimos variables de colores para usarlas abajo
      "$background" = colors.hypr.rgb "background";
      "$foreground" = colors.hypr.rgb "foreground";
      "$comment"    = colors.hypr.rgb "comment";
      "$selection"  = colors.hypr.rgb "selection";
      "$cyan"       = colors.hypr.rgb "cyan";
      "$green"      = colors.hypr.rgb "green";
      "$orange"     = colors.hypr.rgb "orange";
      "$pink"       = colors.hypr.rgb "pink";
      "$purple"     = colors.hypr.rgb "purple";
      "$red"        = colors.hypr.rgb "red";
      "$yellow"     = colors.hypr.rgb "yellow";
      
      # --- GENERAL (Estética) ---
      general = {
        gaps_in = 5;
        gaps_out = 10;
        border_size = 2;
        
        "col.active_border" = "$purple $pink 45deg";
        
        # CORREGIDO: Usamos la función colors.hypr.rgba
        "col.inactive_border" = colors.hypr.rgba "comment" 0.5;
        
        layout = "dwindle"; 
      };

      # --- DECORATION ---
      decoration = {
        rounding = 10;
        
        shadow = {
            enabled = true;
            range = 16;
            render_power = 3;
            
            # CORREGIDO: Usamos la función colors.hypr.rgba
            color = colors.hypr.rgba "background" 0.6;
        };

        blur = {
          enabled = true;
          size = 3;
          passes = 1;
          new_optimizations = true;
        };
      };

      # --- ANIMATIONS ---
      animations = {
        enabled = true;
        bezier = [
          "linear, 0.0, 0.0, 1.0, 1.0"
          "easeOut, 0.33, 1, 0.68, 1"
          "smooth, 0.4, 0, 0.2, 1"
        ];
        animation = [
          "windows, 1, 5, easeOut, slide"
          "border, 1, 10, linear"
          "fade, 1, 5, easeOut"
          "workspaces, 1, 4, smooth, slide"
        ];
      };
      
      # --- EXEC ONCE (Inicio) ---
      exec-once = [
        "waybar &"
        "dunst &"
        #"nm-applet --indicator &"
        #"blueman-applet &"
        "power-profiles-daemon &"
        "hyprctl setcursor ${theme.cursor.name} ${toString theme.cursor.size}"
        "swww-init" 
        "swww-daemon &"
      ];

 
    };
  };
}