{ self, ... }: {
  flake.modules.nixos.role-graphical = {
    imports = with self.modules.nixos; [
      niri
      dms-shell
      dms-greeter

      audio

      cliphist
      fonts
      portals
      wlclipboard
      theme
    ];
  };

  flake.modules.homeManager.role-graphical = {
    imports = with self.modules.homeManager; [
      niri
      xdg
      dms-shell

      ghostty
      zen

      mpv
      ytmusic

      theme

    ];
  };
}
