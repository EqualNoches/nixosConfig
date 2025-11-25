{ pkgs, ... }:

{
  # Fuentes del sistema
  fonts.packages = with pkgs; [
    # --- Fuentes Básicas ---
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-emoji
    liberation_ttf
    fira-code
    fira-code-symbols

    # --- NERD FONTS (NUEVA SINTAXIS) ---
    # Ya no se usa nerdfonts.override. Ahora son paquetes individuales.
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only # Bueno para tener iconos extra si faltan
  ];
}