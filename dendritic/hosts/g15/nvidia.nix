{
  flake.modules.nixos.g15 =
    {
      config,
      lib,
      pkgs,
      vars,
      ...
    }:
    {
      boot = {
        blacklistedKernelModules = [ "nouveau" ];
      };
      services = {
        xserver.videoDrivers = [
          "amdgpu"
          "nvidia"
        ];
      };
      hardware = {
        graphics = {
          enable = true;
          enable32Bit = true;
          extraPackages = with pkgs; [
            libva-vdpau-driver
            libvdpau-va-gl
          ];
        };
        nvidia = {
          forceFullCompositionPipeline = true; # for tearing
          videoAcceleration = true;
          open = true;
          nvidiaSettings = true;
          package = config.boot.kernelPackages.nvidiaPackages.production;
          prime = {
            /*
              offload = {
                enable = true;
                enableOffloadCmd = true;
              };
            */
            sync.enable = true;
            amdgpuBusId = "PCI:6:0:0";
            nvidiaBusId = "PCI:1:0:0";
          };
          powerManagement.enable = true;
        };
      };
      environment.systemPackages = with pkgs; [
        nvtopPackages.nvidia # provide power usage graph
      ];
    };
}
