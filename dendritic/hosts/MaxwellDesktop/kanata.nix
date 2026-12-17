{
  flake.modules.nixos.desktop = {
    services = {
      ratbagd.enable = true;
      kanata = {
        enable = true;
        keyboards.internalKeyboard = {
          config = ''
            (defsrc end)
            (deflayer default lalt)
          '';
          devices = [ "/dev/input/by-id/usb-Logitech_G502_HERO_Gaming_Mouse_067039603137-if01-event-kbd" ];
        };
      };
    };
  };
}
