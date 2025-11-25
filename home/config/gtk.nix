{ config, pkgs, ... }:
let
  # Importamos el tema correctamente como función
  theme = import ./../../user/theme.nix {};

  # Definición del tema Catppuccin
  catppuccin-gtk-theme = pkgs.stdenv.mkDerivation rec {
    pname = "catppuccin-gtk-theme";
    version = "custom-0.1";

    src = pkgs.fetchFromGitHub {
      owner = "Fausto-Korpsvart";
      repo = "Catppuccin-GTK-Theme";
      rev = "f25d8cf688d8f224f0ce396689ffcf5767eb647e";
      sha256 = "sha256-W+NGyPnOEKoicJPwnftq26iP7jya1ZKq38lMjx/k9ss=";
    };

    sourceRoot = "source";

    nativeBuildInputs = [
      pkgs.python3
      pkgs.sassc
      pkgs.jdupes
    ];

    propagatedUserEnvPkgs = [ pkgs.gtk-engine-murrine ];

    dontBuild = true;

    postPatch = ''
      find -name "*.sh" -print0 | while IFS= read -r -d ''' file; do
        patchShebangs "$file"
      done
    '';

    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/themes
      ./themes/install.sh \
        --name ${pname} \
        --dest $out/share/themes
      jdupes --quiet --link-soft --recurse $out/share
      runHook postInstall
    '';
  };
in {
  home.packages = [ pkgs.dconf ];
  gtk.enable = true;

  # --- CONFIGURACIÓN DEL CURSOR ---
  # Correcto: theme.cursor es un set, así que accedemos a .name
  gtk.cursorTheme.package = pkgs.simp1e-cursors;
  gtk.cursorTheme.name =  theme.cursor.name; 
  gtk.cursorTheme.size = 16;

  home.pointerCursor.package = pkgs.simp1e-cursors;
  home.pointerCursor.name = theme.cursor.name;
  home.pointerCursor.size = 16;

  # --- CONFIGURACIÓN DE ICONOS ---
  gtk.iconTheme.package = pkgs.papirus-icon-theme;
  
  # CORREGIDO: En theme.nix la variable se llama 'iconTheme', no 'icon'
  gtk.iconTheme.name = "${theme.iconTheme}";

  # --- CONFIGURACIÓN DEL TEMA ---
  gtk.theme.package = catppuccin-gtk-theme;
  gtk.theme.name = "catppuccin-gtk-theme"; 

  gtk.gtk3.extraConfig = {
        gtk-application-prefer-dark-theme=1;
        gtk-dialogs-use-header=false;
        gtk-cursor-theme-size=0;
        gtk-toolbar-style="GTK_TOOLBAR_BOTH";
        gtk-toolbar-icon-size="GTK_ICON_SIZE_LARGE_TOOLBAR";
        gtk-button-images=1;
        gtk-menu-images=1;
        gtk-enable-event-sounds=1;
        gtk-enable-input-feedback-sounds=1;
        gtk-xft-antialias=1;
        gtk-xft-hinting=1;
        gtk-xft-hintstyle="hintfull";
        gtk-xft-rgba="none";
  };
}