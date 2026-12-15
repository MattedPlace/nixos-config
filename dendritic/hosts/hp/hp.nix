{
  inputs,
  config,
  self,
  ...
}:
let
  host = {
    name = "hp";
    user.name = "Maxwell";
    state.version = "22.05";
    system = "x86_64-linux";
  };
in
{
  flake.nixosConfigurations.hp = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      inputs.home-manager.nixosModules.home-manager
      self.modules.nixos.role-laptop
      self.modules.nixos.hp
    ];
  };
  flake.modules.nixos.hp = {
    inherit host;
    home-manager.users.${host.user.name} = {
      imports = with config.flake.modules.homeManager; [
        role-laptop
        {
          wayland.windowManager.niri.settings.output = [
            {
              _args = [ "eDP-1" ];
              mode = "1920x1080@60";
              scale = 1.0;
            }
          ];
        }
      ];
    };
  };
}
