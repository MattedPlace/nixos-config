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
          ensureProfiles = {
            profiles = {
              "Bill Wi the Science Fi" = {
                connection = {
                  id = "Bill Wi the Science Fi";
                  type = "wifi";
                  zone = "home";
                };
                wifi = {
                  mode = "infrastructure";
                  ssid = "Bill Wi the Science Fi";
                };
              };
            };
          };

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
              "samba-smbd"
            ];
            ports = [
              {
                port = 445; # samba
                protocol = "tcp";
              }
              {
                port = 9696; # prowlar
                protocol = "tcp";
              }
              {
                port = 32400;
                protocol = "tcp";
              } # Plex Media Server
              {
                port = 32410;
                protocol = "udp";
              } # GDM local discovery
              {
                port = 32412;
                protocol = "udp";
              }
              {
                port = 32413;
                protocol = "udp";
              }
              {
                port = 32414;
                protocol = "udp";
              }
            ];
          };
        };
      };

    };
}
