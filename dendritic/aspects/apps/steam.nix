{ ... }: {
  flake.modules.nixos.steam = { config, pkgs, ... }: {
    users.users.${config.host.user.name}.extraGroups = [
      "steamcmd"
      "gamemode"
    ];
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
    programs.steam = {
      enable = true;
      package = pkgs.steam.override {
        extraEnv = {
          GAMEMODERUN = "1";
        };
      };
    };
    programs.gamemode = {
      enable = true;
      settings.general = {
        renice = 10;
        inhibit_screensaver = 1;
      };
    };
  };
}
