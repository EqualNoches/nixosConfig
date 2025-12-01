{ pkgs, ... }:
{
  wayland.windowManager.hyprland.settings = {

    # --- TECLADO (INPUT) ---
    input = {
      # Configuración para Dell XPS (Inglés US con acentos)
      kb_layout = "us";
      kb_variant = "intl";       # Usa "intl" si quieres escribir ñ con AltGr + n
      kb_model = "";
      kb_options = "";
      kb_rules = "grp:shift_caps_toggle";

      follow_mouse = 1;
      sensitivity = 0;

      touchpad = {
        natural_scroll = true;
        scroll_factor = 0.5; # Ajuste de velocidad de scroll
      };
    };

    # --- GESTOS TÁCTILES ---
    gestures = {
      workspace_swipe = true;
      workspace_swipe_fingers = 3;
    };

    # --- PANTALLA (MONITOR) ---
    # Aquí va la configuración de tu pantalla 1920x1200
    # Opción A: Resolución nativa con Zoom (Recomendado para nitidez)
    monitor = "eDP-1, preferred, auto, 1.6"; 

    # Opción B: Resolución forzada (Descomenta si prefieres esta)
    # monitor = "eDP-1, 1920x1200@60, 0x0, 1";
  };
}