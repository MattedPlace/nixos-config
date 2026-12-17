{
  flake.modules.nixos.role-base =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      networking = {
        useDHCP = lib.mkDefault true;
        hostName = config.host.name;
        enableIPv6 = false;
        networkmanager = {
          enable = true;
          plugins = with pkgs; [ networkmanager-openvpn ];
        };
      };
      systemd.services.NetworkManager-wait-online.enable = false;
      networking.nftables.enable = true;
      services.firewalld = {
        enable = true;
        settings.DefaultZone = "public";
        zones = {
          home = {
            forward = true;
            services = [
              "samba-client"
            ];
          };
        };
      };
    };

}
