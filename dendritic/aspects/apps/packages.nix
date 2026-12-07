{
  flake.modules.nixos.packages =
    {
      pkgs,
      inputs,
      ...
    }:
    {
      environment = {
        systemPackages = with pkgs; [
          wpsoffice
          google-chrome
          signal-desktop
          nautilus
          tuxtype
          inputs.yt-x.packages.${pkgs.stdenv.hostPlatform.system}.default

          coreutils # GNU Utilities
          killall # Process Killer
          lshw # Hardware Config
          nix-tree # Browse Nix Store
          pciutils # Manage PCI
          ripgrep # Recursive Search
          smartmontools # Disk Health
          tldr # Helper
          trash-cli # Recycle Bin
          usbutils # Manage USB
          wget # Retriever
          xdg-utils # Environment integration

          # Apps
          appimage-run # Runs AppImages on NixOS

          # File Management
          file-roller # Archive Manager
          p7zip # Zip Encryption
          unzip # Zip Files
          unrar # Rar Files
          zip # Zip
        ];
      };
    };
}
