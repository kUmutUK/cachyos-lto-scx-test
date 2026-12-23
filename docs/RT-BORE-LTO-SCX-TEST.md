# RT-Bore-LTO + sched_ext SCX test profile

## Scope

This repository isolates the primary daily kernel profile from the larger
NixOS desktop configuration. It does not contain or rehost upstream CachyOS
kernel source, binaries, kernel modules, or build outputs.

## Kernel derivation

The extracted expression in `nix/kernel-package.nix` derives
`linux-cachyos-rt-bore-lto-scx-test` from the pinned upstream
`linux-cachyos-rt-bore-lto` package.

The source configuration sets:

- `processorOpt = "x86_64-v3"`
- `bbr3 = true`
- caller-selectable `kcfi`
- `MAXSMP = n`
- `NR_CPUS = 128`
- `LOCALVERSION = "-cachyos-lto-scx-test"`

RT-Bore, PREEMPT_RT, ThinLTO and BPF remain inherited from the upstream
RT-Bore-LTO configuration. The NixOS flake uses the CachyOS pinned overlay
and builds the out-of-tree module package set against the same Nixpkgs input.

## sched_ext policy

The reference NixOS configuration enables `services.scx-loader` and selects
`scx_bpfland` by default. The host option allowed the following policies:

- `scx_bpfland`
- `scx_lavd`
- `scx_rusty`
- `scx_flash`
- `scx_p2pq`
- `scx_cake`

sched_ext is the userspace-selected normal-task scheduler. If it is stopped
or cannot activate, the kernel's BORE/EEVDF scheduler remains the fallback.
The separate CPU governor and GameMode priority controls are not part of this
kernel package expression.

## Why the SCX test suffix remains

The source comments record that the cpumask-limited profile was promoted
after a successful reference-host boot. The package/module suffix was
preserved to avoid changing the tested artifact identity and cache paths.

This is not proof that the cpumask change fixed the original allocator
failure. A clean build, boot test, scheduler validation and workload testing
are still required before changing the configuration or claiming that an
underlying kernel issue is resolved.

## Reproducibility pins

See `pins/cachyos-kernel.json` for the exact CachyOS Flake and nested
Nixpkgs revisions captured by the source repository's current `flake.lock`.
The upstream reference is pinned by commit, not merely by the moving
`release` branch.

The x86-64-v3 target requires a compatible CPU. Do not assume that every
x86-64 machine can boot this kernel.

## Validation boundary

`tests/check-kernel-profile.py` checks that the extracted source retains
the key derivation settings. It is a static regression check only; it does
not build the kernel, test modules, boot a machine or validate sched_ext
runtime behavior.
