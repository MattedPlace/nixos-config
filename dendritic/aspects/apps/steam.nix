{ ... }: {
  flake.modules.nixos.steam = { config, pkgs, ... }: {
    programs.steam.enable = true;
    programs.gamemode.enable = true;
    users.users.${config.host.user.name}.extraGroups = [ "steamcmd" ];
    environment = {
      systemPackages = with pkgs; [
        protonup-qt
        mangohud
        gamescope
        steamtinkerlaunch
        protontricks
        steam-run
      ];
    };

  };
}
