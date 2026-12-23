#!/usr/bin/env python3
"""Static regression checks for the extracted CachyOS kernel profile."""

from pathlib import Path

root = Path(__file__).resolve().parents[1]
nix = (root / "nix/kernel-package.nix").read_text(encoding="utf-8")

checks = {
    "upstream RT-Bore-LTO package": "linux-cachyos-rt-bore-lto.override" in nix,
    "x86-64-v3 processor target": 'processorOpt = "x86_64-v3";' in nix,
    "BBRv3 enabled": "bbr3 = true;" in nix,
    "MAXSMP disabled": "MAXSMP = cachyosPkgs.lib.mkForce no;" in nix,
    "NR_CPUS fixed at 128": 'freeform "128"' in nix,
    "SCX test local version": 'LOCALVERSION = freeform "-cachyos-lto-scx-test";' in nix,
    "derivation identity preserved": 'pname = "linux-cachyos-rt-bore-lto-scx-test";' in nix,
}
failed = [name for name, ok in checks.items() if not ok]
for name, ok in checks.items():
    print(("PASS: " if ok else "FAIL: ") + name)
if failed:
    raise SystemExit(1)
