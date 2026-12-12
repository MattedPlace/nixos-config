{
  flake.modules.nixos.g15 =
    {
      pkgs,
      ...
    }:
    {
      services.xserver.videoDrivers = [
        "amdgpu"
        "nvidia"
      ];

      /*
        environment.sessionVariables = {
          GAMEMODERUNEXEC = "nvidia-offload";
        };
      */

      hardware = {
        graphics = {
          enable = true;
          enable32Bit = true;
          extraPackages = with pkgs; [
            nvidia-vaapi-driver
          ];
        };

        nvidia = {
          modesetting.enable = true;
          open = true;
          nvidiaSettings = true;
          videoAcceleration = true;
          forceFullCompositionPipeline = false;
          branch = "stable";
          powerManagement = {
            enable = true;
            # Keep false if you experience GPU clock-drop stutters; set true only for battery life
            #finegrained = true;
          };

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
        };
      };

      environment.systemPackages = with pkgs; [
        nvtopPackages.nvidia
      ];
    };
}
