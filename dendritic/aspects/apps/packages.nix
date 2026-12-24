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
          tldr # Helper
          trash-cli # Recycle Bin
          usbutils # Manage USB
          wget # Retriever
          ripgrep # grep tool

          # File Management
          file-roller # Archive Manager
          p7zip # Zip Encryption
          unzip # Zip Files
          unrar # Rar Files
          zip # Zip
          baobab # disk usage analyazer
        ];
      };
    };
}
