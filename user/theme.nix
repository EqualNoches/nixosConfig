{}:
# theme.nix — Configuración de tema organizada para Hyprland
let
  # --- Tema y Cursores ---
  theme = "dracula";
  icon = "Papirus-Dark";
  cursor = "Dracula-cursors";
  cursor-size = 24;
  
  font-ui = "Inter";       
  font-mono = "Fira-Code Nerd Font"; 
  # Fuentes de respaldo (fallbacks)
  font-serif = "Noto Serif";      
  font-symbol = "Symbols Nerd Font"; 
  font-emoji = "Noto Color Emoji";  

  # --- Tamaños de Fuente ---
  font-size = 11;           
  font-size-large = 18;     

in
# Output: The data structure
{
  # --- Metadatos del Tema ---
  name = theme;
  iconTheme = icon;
  cursor = {
    name = cursor;
    size = cursor-size;
  };
  fonts = {
    families = {
      ui = font-ui;
      monospace = font-mono;
      serif = font-serif;
      symbol = font-symbol;
      emoji = font-emoji;
    };

    sizes = {
      default = font-size;
      large = font-size-large;
    };
  };
}