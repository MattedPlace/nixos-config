{
  flake.modules.nixos.samba =
    { config, ... }:
    {
      services = {
        samba = {
          enable = true;
          nmbd.enable = false;
          settings = {
            # Set Password: $ smbpasswd -a <user>
            share = {
              "path" = "/home/${config.host.user.name}/samba-share";
              "guest ok" = "no";
              "read only" = "no";
            };
          };
          openFirewall = false;
        };
        samba-wsdd = {
          enable = true;
          openFirewall = false;
        };
      };
    };
}
