{ config, pkgs, ... }:

{
  # --- Parámetros del Kernel Esenciales para NVIDIA en Wayland ---
  boot.kernelParams = [ "nvidia-drm.modeset=1" ];
  boot.kernelModules = [ "nvidia" ];

  # --- Variables de Entorno Específicas de Wayland para NVIDIA ---
  environment.variables = {
    WLR_NO_HARDWARE_CURSORS = "1";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    __GL_VRR_ALLOWED = "0";
    __GL_GSYNC_ALLOWED = "0";
  };

  # --- Habilitar OpenGL, Xwayland y Aceleración de Video (VA-API) ---
  hardware.graphics = {
    enable = true;
    enable32Bit = true;

    # --- Aceleración de Video (VA-API) para el iGPU Intel ---
    # Esto va DENTRO de hardware.graphics
    extraPackages = with pkgs; [
      intel-media-driver # Driver VA-API moderno para Intel (Correcto para XPS 15 9510)
      vaapiVdpau         
      libvdpau-va-gl     
    ];
  }; 
  # <--- AQUÍ es donde se cierra hardware.graphics correctamente

  # Habilita Xwayland para aplicaciones X11
  programs.xwayland.enable = true;

  # --- Configuración del Driver de NVIDIA ---
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    # --- Configuración de NVIDIA Prime (Laptops Híbridos) ---
    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };

    # --- Gestión de Energía ---
    powerManagement = {
      enable = true;
      finegrained = true;
    };
  };
}