# snowcrate

My NixOS configuration, covering three machines: desktop, g15 (laptop), and hp (laptop). Single user throughout (${config.host.user.name}).

## Layout

This is a flake-parts flake using the dendritic pattern: every `.nix` file under `dendritic/` is picked up automatically by `import-tree` and contributes to a `flake.modules.<class>.<name>` option, where class is `nixos` or `homeManager`. There's no central list of modules to keep in sync by hand; adding a file is enough to make it available.

Within `dendritic/`, the structure is:

- `aspects/` - one concern per file (a program, a service, a piece of hardware config), grouped loosely into subdirectories by topic. Each aspect defines a NixOS module, a home-manager module, or both, under the same name.
- `roles/` - bundles of aspects. `role-base` is the shared foundation almost everything imports; `role-desktop`, `role-laptop`, and `role-server` build on it with whatever's specific to that kind of machine.
- `hosts/` - one file per machine, each declaring a `flake.nixosConfigurations.<name>` output directly. This is where a role gets attached to an actual host along with its hardware and disk config.

Outside `dendritic/`:

- `packages/` - standalone tools this repo builds, mostly small shell scripts wrapped with `writeShellScriptBin` (deploy tooling, dotfile-state backup, etc).
- `overlays/` - the handful of package overrides that don't fit anywhere else.

To add a new piece of config: drop a file under the right `aspects/` subdirectory, name the module something sensible, and import it from whichever role(s) should have it. To add a host: a new file under `machines/`, a new file under `dendritic/hosts/`, and a role to build it from.

