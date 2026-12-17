{
  flake.modules.nixos.desktop = {
    boot = {
      blacklistedKernelModules = [ "nouveau" ];
    };
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
      };
      nvidia = {
        modesetting.enable = true;
        powerManagement.enable = true;
        powerManagement.finegrained = false; # only useful on Turing+ with PRIME
        branch = "legacy_580";
        open = false;
        nvidiaSettings = true;
      };
    };
  };
}
