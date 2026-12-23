# Source provenance

Extracted from `kUmutUK/nixos-hyprland-vfio` at commit:

`6f653db733c3d5ee498b287e6f402ce8f2f38489`

Relevant source locations:

- `nixos/flake.nix:132-173` — RT-Bore-LTO base and SCX-test kernel derivation.
- `nixos/flake.nix:198-214` — pinned CachyOS overlay and primary kernel selection.
- `nixos/hosts/nixos/configuration.nix:474-484` — `scx-loader` integration.
- `nixos/hosts/nixos/host-settings.nix:48-60` — sched_ext policy options and default.
- `nixos/flake.lock` — exact CachyOS input and transitive dependency pins.

This repository intentionally does not copy the host's full NixOS
configuration, machine identifiers, disk UUIDs, personal settings, kernel
binary outputs, or upstream CachyOS source tree. The complete system-level
configuration remains in the source repository.
