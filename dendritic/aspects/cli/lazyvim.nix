# modules/lazyvim.nix
{ inputs, config, ... }: {
  # Contribute a reusable home-manager aspect
  flake.modules.homeManager.lazyvim =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    {
      # Make the home-manager module available
      imports = [
        inputs.lazyvim.homeManagerModules.default
      ];
      programs.lazyvim = {
        enable = true;

        # Point at your existing LazyVim config directory
        configFiles = ./lazyvim; # relative to this file, or use an absolute path / flake input

        extras = {
          lang.nix.enable = true;
          lang.python.enable = true;
        };

        treesitterParsers = with pkgs.vimPlugins.nvim-treesitter-parsers; [
          nix
        ];
        extraPackages = with pkgs; [
          # LSPs
          nixd
          python313Packages.python-lsp-server # or pyright

          # Formatters
          prettier
          alejandra
          nixfmt
          python313Packages.black
          python313Packages.isort

          # Tools
          ripgrep
          fd
          git
          lazygit
          tree-sitter
          curl
          unzip
          wget
          gcc
          libuv
          unibilium
          python313Packages.tomlkit

          statix
          codeium
        ];
      };
      home.activation.blinkCmpWritable = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        dest="$HOME/.local/share/nix-vim-plugins/blink.cmp"
        src="${pkgs.vimPlugins.blink-cmp}"
        if [ "$(cat "$dest/.nix-src" 2>/dev/null)" != "$src" ]; then
          $DRY_RUN_CMD rm -rf "$dest"
          $DRY_RUN_CMD mkdir -p "$dest"
          $DRY_RUN_CMD cp -rL "$src/." "$dest/"
          $DRY_RUN_CMD chmod -R u+w "$dest"
          $DRY_RUN_CMD echo "$src" > "$dest/.nix-src"
        fi
      '';

    };
}
