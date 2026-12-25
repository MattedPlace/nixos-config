{ inputs, ... }: {
  flake.modules.homeManager.zen = { config, ... }: {
    imports = [ inputs.zen-browser.homeModules.default ];
    stylix.targets.zen-browser.profileNames = [ config.host.user.name ];
    programs.zen-browser = {
      enable = true;
      profiles.${config.host.user.name} = {
        isDefault = true;
        path = "deuteqrr.Default Profile";
        settings = { };
      };
    };
  };
}
