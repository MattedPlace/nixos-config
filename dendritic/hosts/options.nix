{
  lib,
  ...
}:

with lib;
let
  hostOptions = {
    name = mkOption {
      type = types.str;
      example = "nixos";
      description = "Host name";
    };

    user.name = mkOption {
      type = types.str;
      example = "username";
      default = "Maxwell";
      description = "Host username";
    };

    state = mkOption {
      type = types.submodule {
        options = {
          version = mkOption {
            type = types.str;
            example = "22.05";
            description = "NixOS state version";

          };
        };
      };
    };

    system = mkOption {
      type = types.str;
      example = "x86_64-linux";
      description = "System architecture";
    };

    tools = mkOption {
      type = types.listOf (
        types.enum [
          "claude"
          "opencode"
          "pi"
        ]
      );
      default = [ "opencode" ];
      description = "Active AI tool";
    };

    shell = mkOption {
      type = types.str;
      example = "hyprland";
      description = "Graphical Shell";
    };

    isNixOS = mkOption {
      type = types.bool;
      default = false;
      description = "If NixOS";
    };

    isHomeManager = mkOption {
      type = types.bool;
      default = false;
      description = "If Home Manager";
    };
  };
in
{
  flake.modules.nixos.role-base = {
    options.host = hostOptions;
    config.host.isNixOS = lib.mkDefault true;
  };

  flake.modules.homeManager.role-base = {
    options.host = hostOptions;
    config.host.isHomeManager = lib.mkDefault true;
  };
}
