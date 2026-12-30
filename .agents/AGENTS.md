# NixOS Configuration Rules

## Architecture
- This repository uses `flake-parts` (`flake.modules.nixos.*` and `flake.modules.homeManager.*`).
- Managed hosts:
  - `g15` (AMD laptop)
  - `hp` (Intel Core i7-4710HQ laptop)
  - `desktop` (Desktop PC)

## Safety & Verification
- NEVER run `sudo`, `nixos-rebuild switch`, `nh os switch`, or `nh os boot`.
- Always verify NixOS and Home Manager option names using the `nixos` MCP tools before writing or editing them.
- Validate that ONLY ONE host evaluates and build cleanly using: `nh os build -H g15 .`

