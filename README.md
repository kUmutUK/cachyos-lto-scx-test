# CachyOS RT-Bore-LTO + sched_ext SCX test profile

This repository isolates the CachyOS RT-Bore-LTO kernel profile and its sched_ext
integration from the larger NixOS desktop configuration.

## Source of truth

The implementation was extracted from
[`kUmutUK/nixos-hyprland-vfio`](https://github.com/kUmutUK/nixos-hyprland-vfio)
at source commit `6f653db733c3d5ee498b287e6f402ce8f2f38489`.
The original NixOS repository remains authoritative for the complete host
configuration. This repository is a focused, reviewable copy of the kernel
profile and its reproducibility pins; it does not modify or replace that
repository.

## Profile

- Upstream package: `linux-cachyos-rt-bore-lto`
- Target system: `x86_64-linux`
- Processor target: `x86_64-v3`
- BBRv3: enabled
- KCFI: caller-selectable in the extracted Nix function
- Derived package identity: `linux-cachyos-rt-bore-lto-scx-test`
- Kernel options: `MAXSMP=n`, `NR_CPUS=128`,
  `LOCALVERSION=-cachyos-lto-scx-test`
- RT-Bore, PREEMPT_RT, ThinLTO and BPF remain supplied by the upstream
  CachyOS RT-Bore-LTO package.

The companion NixOS configuration uses `scx-loader` with `scx_bpfland`
as the default sched_ext policy. If sched_ext is stopped or unavailable,
the kernel falls back to its BORE/EEVDF scheduler.

The cpumask-limited profile was promoted after a successful reference-host
boot. This does **not** prove that disabling MAXSMP or setting NR_CPUS=128
fixed the earlier allocator failure. Treat it as a tested configuration,
not a universal compatibility claim.

## Layout

- `nix/kernel-package.nix`: extracted kernel derivation function.
- `nix/scx-loader.nix`: small, host-agnostic sched_ext module.
- `pins/cachyos-kernel.json`: exact upstream revisions from the source
  NixOS flake lock.
- `docs/RT-BORE-LTO-SCX-TEST.md`: design notes and validation boundaries.
- `tests/check-kernel-profile.py`: textual regression checks for key
  derivation settings.

## Use

The kernel function expects the pinned CachyOS flake input and its matching
Nixpkgs package set to be passed as arguments. See
[`nix/kernel-package.nix`](nix/kernel-package.nix) and the pins file.
The target CPU must support x86-64-v3.

Run the repository's static profile check with:

```sh
python3 tests/check-kernel-profile.py
```

No kernel image, module tree, build output, binary cache, or upstream kernel
source is stored here. Those are fetched or built from the pinned upstream
input.

## License

MIT. See [LICENSE](LICENSE).
