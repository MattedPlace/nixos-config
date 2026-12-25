{
  flake.modules.nixos.libvirtd = { config, ... }: {
    virtualisation.libvirtd.enable = true;
    users.users.${config.host.user.name}.extraGroups = [ "libvirtd" ];
  };
}
