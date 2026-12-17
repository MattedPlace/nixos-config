{
  inputs,
  config,
  self,
  ...
}:
let
  host = {
    name = "MaxwellDesktop";
    user.name = "Maxwell";
    state.version = "25.11";
    system = "x86_64-linux";
  };
in
{
  flake.nixosConfigurations.desktop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      inputs.home-manager.nixosModules.home-manager
      self.modules.nixos.role-desktop
      self.modules.nixos.desktop
    ];
  };
  flake.modules.nixos.desktop = {
    inherit host;
    home-manager.users.${host.user.name} = {
      imports = [
        config.flake.modules.homeManager.role-desktop
        {
          wayland.windowManager.niri.settings.output = [
            {
              _args = [ "HDMI-A-1" ];
              mode = "1920x1080@60";
              scale = 1.0;
            }
          ];
        }
      ];
    };
  };
}
