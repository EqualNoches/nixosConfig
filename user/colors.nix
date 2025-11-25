# colors.nix — Paleta de Dracula con helpers para HEX, RGB/A, y HSL
{ }:

let
  # --- Paleta completa de Dracula (hex, rgb, hsl) ---
  palette = {
    # --- Paleta Oficial de Dracula ---
    background  = { hex = "#282a36"; rgb = { r = 40;  g = 42;  b = 54;  }; hsl = { h = 231; s = 15; l = 18; }; };
    currentLine = { hex = "#44475a"; rgb = { r = 68;  g = 71;  b = 90;  }; hsl = { h = 232; s = 14; l = 31; }; };
    foreground  = { hex = "#f8f8f2"; rgb = { r = 248; g = 248; b = 242; }; hsl = { h = 60;  s = 30; l = 96; }; };
    comment     = { hex = "#6272a4"; rgb = { r = 98;  g = 114; b = 164; }; hsl = { h = 229; s = 29; l = 51; }; };
    cyan        = { hex = "#8be9fd"; rgb = { r = 139; g = 233; b = 253; }; hsl = { h = 191; s = 97; l = 77; }; };
    green       = { hex = "#50fa7b"; rgb = { r = 80;  g = 250; b = 123; }; hsl = { h = 135; s = 94; l = 65; }; };
    orange      = { hex = "#ffb86c"; rgb = { r = 255; g = 184; b = 108; }; hsl = { h = 31;  s = 100; l = 71; }; };
    pink        = { hex = "#ff79c6"; rgb = { r = 255; g = 121; b = 198; }; hsl = { h = 326; s = 100; l = 74; }; };
    purple      = { hex = "#bd93f9"; rgb = { r = 189; g = 147; b = 249; }; hsl = { h = 265; s = 91; l = 78; }; };
    red         = { hex = "#ff5555"; rgb = { r = 255; g = 85;  b = 85;  }; hsl = { h = 0;   s = 100; l = 67; }; };
    yellow      = { hex = "#f1fa8c"; rgb = { r = 241; g = 250; b = 140; }; hsl = { h = 64;  s = 95; l = 76; }; };

    # --- Aliases de Catppuccin Mapeados a Dracula (para compatibilidad) ---

    # Neutros
    base      = { hex = "#282a36"; rgb = { r = 40;  g = 42;  b = 54;  }; hsl = { h = 231; s = 15; l = 18; }; }; # -> background
    mantle    = { hex = "#282a36"; rgb = { r = 40;  g = 42;  b = 54;  }; hsl = { h = 231; s = 15; l = 18; }; }; # -> background
    crust     = { hex = "#282a36"; rgb = { r = 40;  g = 42;  b = 54;  }; hsl = { h = 231; s = 15; l = 18; }; }; # -> background
    surface0  = { hex = "#282a36"; rgb = { r = 40;  g = 42;  b = 54;  }; hsl = { h = 231; s = 15; l = 18; }; }; # -> background
    surface1  = { hex = "#44475a"; rgb = { r = 68;  g = 71;  b = 90;  }; hsl = { h = 232; s = 14; l = 31; }; }; # -> currentLine
    surface2  = { hex = "#44475a"; rgb = { r = 68;  g = 71;  b = 90;  }; hsl = { h = 232; s = 14; l = 31; }; }; # -> currentLine
    overlay0  = { hex = "#44475a"; rgb = { r = 68;  g = 71;  b = 90;  }; hsl = { h = 232; s = 14; l = 31; }; }; # -> currentLine
    overlay1  = { hex = "#6272a4"; rgb = { r = 98;  g = 114; b = 164; }; hsl = { h = 229; s = 29; l = 51; }; }; # -> comment
    overlay2  = { hex = "#6272a4"; rgb = { r = 98;  g = 114; b = 164; }; hsl = { h = 229; s = 29; l = 51; }; }; # -> comment

# Agrega esto debajo de 'currentLine' o junto a los otros colores
    selection   = { hex = "#44475a"; rgb = { r = 68;  g = 71;  b = 90;  }; hsl = { h = 232; s = 14; l = 31; }; };
    # Texto
    text      = { hex = "#f8f8f2"; rgb = { r = 248; g = 248; b = 242; }; hsl = { h = 60;  s = 30; l = 96; }; }; # -> foreground
    subtext0  = { hex = "#6272a4"; rgb = { r = 98;  g = 114; b = 164; }; hsl = { h = 229; s = 29; l = 51; }; }; # -> comment
    subtext1  = { hex = "#6272a4"; rgb = { r = 98;  g = 114; b = 164; }; hsl = { h = 229; s = 29; l = 51; }; }; # -> comment

    # Acentos
    rosewater = { hex = "#f1fa8c"; rgb = { r = 241; g = 250; b = 140; }; hsl = { h = 64;  s = 95; l = 76; }; }; # -> yellow
    flamingo  = { hex = "#ffb86c"; rgb = { r = 255; g = 184; b = 108; }; hsl = { h = 31;  s = 100; l = 71; }; }; # -> orange
    peach     = { hex = "#ffb86c"; rgb = { r = 255; g = 184; b = 108; }; hsl = { h = 31;  s = 100; l = 71; }; }; # -> orange
    maroon    = { hex = "#ff5555"; rgb = { r = 255; g = 85;  b = 85;  }; hsl = { h = 0;   s = 100; l = 67; }; }; # -> red
    mauve     = { hex = "#bd93f9"; rgb = { r = 189; g = 147; b = 249; }; hsl = { h = 265; s = 91; l = 78; }; }; # -> purple
    lavender  = { hex = "#bd93f9"; rgb = { r = 189; g = 147; b = 249; }; hsl = { h = 265; s = 91; l = 78; }; }; # -> purple
    blue      = { hex = "#bd93f9"; rgb = { r = 189; g = 147; b = 249; }; hsl = { h = 265; s = 91; l = 78; }; }; # -> purple
    teal      = { hex = "#8be9fd"; rgb = { r = 139; g = 233; b = 253; }; hsl = { h = 191; s = 97; l = 77; }; }; # -> cyan
    sky       = { hex = "#8be9fd"; rgb = { r = 139; g = 233; b = 253; }; hsl = { h = 191; s = 97; l = 77; }; }; # -> cyan
    sapphire  = { hex = "#8be9fd"; rgb = { r = 139; g = 233; b = 253; }; hsl = { h = 191; s = 97; l = 77; }; }; # -> cyan
  };

  # --- Base helpers (sin cambios) ---
  toHex = name: palette.${name}.hex;
  toHsl = name: let h = palette.${name}.hsl;
    in "hsl(${toString h.h}deg, ${toString h.s}%, ${toString h.l}%)";
  rgba = name: alpha:
    let c = palette.${name}.rgb;
    in "rgba(${toString c.r}, ${toString c.g}, ${toString c.b}, ${toString alpha})";

  # --- New helpers (sin cambios) ---
  # CSS-style strings (with spaces)
  cssRgb = name: let c = palette.${name}.rgb;
    in "rgb(${toString c.r}, ${toString c.g}, ${toString c.b})";
  cssRgba = name: a: let c = palette.${name}.rgb;
    in "rgba(${toString c.r}, ${toString c.g}, ${toString c.b}, ${toString a})";

  # Hyprland-style strings (no spaces)
  hyprRgb = name: let c = palette.${name}.rgb;
    in "rgb(${toString c.r},${toString c.g},${toString c.b})";
  hyprRgba = name: a: let c = palette.${name}.rgb;
    in "rgba(${toString c.r},${toString c.g},${toString c.b},${toString a})";

  # Hex without '#'
  noHash = s: builtins.substring 1 (builtins.stringLength s - 1) s;

  # RRGGBBAA (for fuzzel, etc.)
  # NOTE: requires a lib with toHexString; we can inline a tiny pad here.
  toHexA = name: a:
    let
      base = noHash (toHex name);
      ai = builtins.floor (a * 255.0);
      ah = builtins.toString (builtins.elemAt
        (map (x: builtins.elemAt "0123456789abcdef" (x)))
        [ ]); # placeholder to keep syntax; we'll build hex below
      hexByte = n:
        let
          digits = "0123456789abcdef";
          hi = builtins.floor (n / 16);
          lo = n - (hi * 16);
        in "${builtins.substring hi 1 digits}${builtins.substring lo 1 digits}";
      aa = hexByte ai;
    in "${base}${aa}";
in
{
  inherit palette toHex toHsl rgba;

  # quick maps
  hex = builtins.mapAttrs (_: v: v.hex) palette;
  hsl = builtins.mapAttrs (_: v: "hsl(${toString v.hsl.h}deg, ${toString v.hsl.s}%, ${toString v.hsl.l}%)") palette;
  rgb = builtins.mapAttrs (_: v: v.rgb) palette;

  # expose new helpers
  css = { rgb = cssRgb; rgba = cssRgba; };
  hypr = { rgb = hyprRgb; rgba = hyprRgba; };
  hexA = toHexA; # -> "RRGGBBAA" without '#'
}