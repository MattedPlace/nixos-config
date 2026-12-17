{
  flake.modules.nixos.antigravity = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      antigravity-cli
      statix
      deadnix
      nixfmt
    ];
  };
}
