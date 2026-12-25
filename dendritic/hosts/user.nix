{
  flake.modules.nixos.user = { pkgs, config, ... }: {
    programs.fish.enable = true;
    security.sudo.wheelNeedsPassword = false;
    security.polkit.enable = true;

    users.users.${config.host.user.name} = {
      isNormalUser = true;
      home = "/home/${config.host.user.name}";
      group = "users";
      shell = pkgs.fish;
      extraGroups = [
        "wheel"
        "video"
        "networkmanager"
        "lp"
        "scanner"
      ];
    };
    environment.systemPackages = with pkgs; [
      #gnome-control-center
      gnome-online-accounts
    ];

    services.gnome.gnome-keyring.enable = true;

    security.pam.services.gnomekey.enableGnomeKeyring = true;

    /*
      home-manager.users.${config.host.user.name} = {
        xdg.desktopEntries.gnome-control-center = {
          name = "Gnome Control Center";
          exec = "env XDG_CURRENT_DESKTOP=GNOME ${pkgs.gnome-control-center}/bin/gnome-control-center";
        };
      };
    */
  };
}
