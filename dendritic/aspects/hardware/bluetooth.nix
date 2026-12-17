#
#  Bluetooth
#
{
  flake.modules.nixos.bluetooth =
    { ... }:
    {
      hardware.bluetooth = {
        enable = true;
        settings = {
          General = {
            Enable = "Source,Sink,Media,Socket";
            ControllerMode = "dual";
          };
          Policy = {
            AutoEnable = true;
            ReconnectAttempts = 0;
          };
        };
      };
    };
}
