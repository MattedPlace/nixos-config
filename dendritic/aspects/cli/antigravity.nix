{
  flake.modules.nixos.antigravity = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      google-antigravity
      google-antigravity-cli
      statix
      deadnix
      nixfmt
    ];
  };
}
