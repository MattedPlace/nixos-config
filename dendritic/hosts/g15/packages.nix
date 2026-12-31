{
  flake.modules.nixos.g15 =
    {
      pkgs,
      ...
    }:
    {
      environment = {
        systemPackages = with pkgs; [
          anki
        ];
      };
      programs = {
        zoom-us.enable = true;
      };
    };
}
