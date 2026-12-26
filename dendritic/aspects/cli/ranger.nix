{
  flake.modules.homeManager.ranger =
    { pkgs, ... }:
    {
      programs.ranger = {
        enable = true;

        # Installs ueberzugpp (which provides the `ueberzug` binary) and python pillow
        extraPackages = with pkgs; [
          ueberzugpp
          python3Packages.pillow
        ];

        # Standard `set <key> <value>` options in rc.conf
        settings = {
          preview_images = true;
          preview_images_method = "ueberzug"; # or "kitty" (Ghostty supports the Kitty graphics protocol natively)
          vcs_aware = true;
          vcs_backend_git = "local";
          show_hidden = true;
        };

        # Non-`set` directives and plugin installation in rc.conf
        extraConfig = ''
          default_linemode devicons
        '';

        # Install the ranger_devicons plugin
        plugins = [
          {
            name = "ranger_devicons";
            src = pkgs.fetchFromGitHub {
              owner = "alexanderjeurissen";
              repo = "ranger_devicons";
              rev = "de64ab26fb581c00a803381d522c6b3e48b79415";
              hash = "sha256-6JEhyU08QEkGdRW2L00ynRaoaaR5PaiVUccEUbtTQuU=";
            };
          }
        ];

        rifle = [
          {
            condition = "mime ^text, label editor";
            command = ''nvim -- "$@"'';
          }
          {
            condition = "ext json";
            command = ''nvim -- "$@"'';
          }
          {
            condition = "mime ^application/json";
            command = ''nvim -- "$@"'';
          }
          {
            condition = "mime ^image, has qimgv, flag f";
            command = ''qimgv -- "$@"'';
          }
        ];
      };
    };
}
