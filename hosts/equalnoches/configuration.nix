#This is your system's configuration file.
{ config, lib, pkgs, ... }:
let
  profile = import ./../../user/profile.nix {};
in {
  imports = [
    ../../modules
    ./hardware-configuration.nix
    ./hardware-optimizations.nix
  ];
# 1. Configuración de discos (reemplazo de disko)
# Basado en la salida de tu 'lsblk -f'
fileSystems."/" = {
  device = "/dev/disk/by-uuid/fdec45e5-2bb7-4781-b85c-061649ae62b8";
  fsType = "ext4";
};

fileSystems."/boot" = {
  device = "/dev/disk/by-uuid/6772-49D1";
  fsType = "vfat";
};

    #No tienes partición de swap, así que lo dejamos vacío
    swapDevices = [ ];

    # 2. Configuración del Bootloader (¡MUY IMPORTANTE!)
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "equalnoches";
  programs.adb.enable = true;


  users.users = {
    ${profile.user} = {
      isNormalUser = true;
      extraGroups = [ "wheel" "networks" "video" "audio" "kvm" "adbusers"];
      initialHashedPassword = "";

    };
  };

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;  # Permite usar comandos de docker si quieres
    defaultNetwork.settings.dns_enabled = true; # Vital para tener internet dentro
  };
  hardware.nvidia-container-toolkit.enable = true;

  # 2. INSTALAR DISTROBOX
  environment.systemPackages = with pkgs; [
    distrobox
  ];
  virtualisation.waydroid.enable = true;

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion

  networking.networkmanager.enable = true;
  programs.fish.enable = true;

  # Tailscale
  services.tailscale.enable = true;


  system.stateVersion = "${profile.nixos-version}";
  virtualisation.libvirtd.enable = true;

  networking.firewall = {
      enable = true;
      trustedInterfaces = [ "waydroid0" ];
    };
}
