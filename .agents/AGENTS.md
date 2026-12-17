# NixOS Configuration Rules

## Architecture
- This repository uses `flake-parts` (`flake.modules.nixos.*` and `flake.modules.homeManager.*`).
- Managed hosts:
  - `g15` (AMD laptop)
  - `hp` (Intel Core i7-4710HQ laptop)
  - `desktop` (Desktop PC)
- Check how `host` is passed (`config.host` vs `specialArgs`) before altering module arguments.
- Respect host-specific hardware differences (e.g., laptop battery/power settings on `g15` and `hp` vs. stationary desktop settings on `desktop`).

## Safety & Verification
- NEVER run `sudo`, `nixos-rebuild switch`, `nh os switch`, or `nh os boot`.
- Always verify NixOS and Home Manager option names using the `nixos` MCP tools before writing or editing them.
- After making changes, run `statix check .` and `deadnix .` to catch anti-patterns and unused arguments.
- Validate that all hosts evaluate and build cleanly using:
  `nh os build -H g15 .`
  `nh os build -H hp .`
  `nh os build -H desktop .`

