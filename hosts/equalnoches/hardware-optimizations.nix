{ config, lib, pkgs, ... }: 

{
  # --- GESTIÓN TÉRMICA (Para Dell) ---
  # Las Dell XPS funcionan mejor con thermald que con 'throttled'
  services.thermald.enable = lib.mkDefault true;

  # --- LECTOR DE HUELLAS (Dell XPS) ---
  # Eliminamos 'python-validity' (es para ThinkPad).
  # Intentamos activar el soporte estándar de fprintd (si tu sensor es soportado por el kernel)
  services.fprintd.enable = true;

  # --- GRÁFICOS NVIDIA ---
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # SOLUCIÓN DEL ERROR:
    # Usamos lib.mkForce para imponer nuestra voluntad sobre la config global.
    # Pongo 'false' (drivers propietarios) porque en laptops XPS suelen dar
    # menos problemas con la suspensión y la batería que los open source.
    open = lib.mkForce false;

    # Configuración necesaria
    modesetting.enable = true;
    powerManagement.enable = true;     # Importante para suspender/hibernar
    powerManagement.finegrained = true; # Apaga la GPU cuando no se usa (ahorra batería)
    
    # Configuración de PRIME (Gráficos Híbridos)
    prime = {
      # Esto permite usar la GPU Intel para el escritorio y Nvidia para juegos
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      
      # NOTA: Si al reiniciar no te da video o va lento, es posible que necesites
      # definir los BusID específicos de tu Intel y Nvidia aquí.
      # Por ahora lo dejamos automático.
    };
  };
}