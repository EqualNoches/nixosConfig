{ pkgs, ... }:

let
  # CORRECCIÓN: Usamos el repo 'igorpadua/Dracula-kde' que sí existe.
  dracula-kvantum = pkgs.fetchFromGitHub {
    owner = "igorpadua";
    repo = "Dracula-kde";
    rev = "master";
    # Pone este hash falso (A) para que Nix falle y te diga el correcto
    sha256 = "sha256-2XMhh99+erfCaCHwrB1nL4DGE5by03AqJXfOmvWiVEY=";
  };
in
{
  qt = {
    enable = true;
    platformTheme.name = "kvantum";
    style.name = "kvantum";
  };

  # La ruta dentro de este repo es Kvantum/Dracula
  xdg.configFile."Kvantum/Dracula".source = "${dracula-kvantum}/Kvantum/Dracula";

  # Configuración para activar el tema
  xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
    [General]
    theme=Dracula
  '';
}