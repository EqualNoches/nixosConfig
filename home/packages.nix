{pkgs, lib, hostname, ...}:
let
  profile = import ./../user/profile.nix {};
  ispersonal-laptop = hostname == "personal-laptop";
  isequalnoches = hostname == "equalnoches";
in {
    # Install applications
  home.packages = with pkgs; [
# --- Sistema y Archivos ---
    xfce.thunar
    bitwarden-desktop
    protonvpn-gui
    protonmail-bridge
    qalculate-gtk

    # --- Navegadores e Internet ---
    brave
    unstable.ferdium        # Mantenemos la versión inestable como pediste
    unstable.signal-desktop # Mantenemos la versión inestable
    nextcloud-client
    qbittorrent

    # --- Desarrollo ---
    neovide
    vscode
    dbeaver-bin
    insomnia
    arduino
    android-studio
    git

    # --- Oficina y Notas ---
    libreoffice
    onlyoffice-desktopeditors
    obsidian

    # --- Diseño y Edición (Gráficos) ---
    gimp
    inkscape
    krita
    imv  # Visor de imágenes

    # --- Multimedia y Audio ---
    kdePackages.kdenlive  # Usamos la versión moderna (Qt6) en vez de libsForQt5
    obs-studio
    audacity
    qpwgraph
    cmus
    supersonic
    fuzzel

    # --- Herramientas de Medios (Conversión/Rippeo) ---
    handbrake
    flacon
    freac
    
  ];
}