{
  flake.modules.nixos.hp =
    { pkgs, ... }:
    {
      services.xserver.videoDrivers = [
        "modesetting"
        "nvidia"
      ];

      environment.sessionVariables = {
        GAMEMODERUNEXEC = "nvidia-offload";
      };

      hardware = {
        graphics = {
          enable = true;
          enable32Bit = true;
          extraPackages = with pkgs; [
            intel-vaapi-driver # VA-API (i965) for Haswell/Broadwell iGPUs
          ];
          extraPackages32 = with pkgs.pkgsi686Linux; [
            intel-vaapi-driver
          ];
        };

        nvidia = {
          modesetting.enable = true;
          open = false; # Required for Maxwell (GTX 860M)
          nvidiaSettings = true;
          videoAcceleration = false; # Let the Intel iGPU handle VA-API video decoding
          forceFullCompositionPipeline = false;
          branch = "legacy_580";

          powerManagement = {
            enable = true;
            # Keep false/commented: Maxwell does not support RTD3 fine-grained power management
            # finegrained = true;
          };

          prime = {
            offload = {
              enable = true;
              enableOffloadCmd = true;
            };
            intelBusId = "PCI:0:2:0";
            nvidiaBusId = "PCI:1:0:0";
          };
        };
      };

      environment.systemPackages = with pkgs; [
        nvtopPackages.nvidia
      ];
    };
}
