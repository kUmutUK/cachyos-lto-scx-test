# Extracted from nixos/flake.nix at 6f653db733c3d5ee498b287e6f402ce8f2f38489.
# Arguments are supplied by the consuming flake; this file does not fetch
# mutable input refs on its own.
{ cachyosKernel
, cachyosPkgs
, system
, kcfi ? false
}:

let
  cachyosKernelHelpers =
    cachyosPkgs.callPackage "\${cachyosKernel}/helpers.nix" { };

  rtBoreLtoV3Kernel =
    cachyosKernel.legacyPackages.\${system}.linux-cachyos-rt-bore-lto.override {
      processorOpt = "x86_64-v3";
      bbr3 = true;
      inherit kcfi;
    };

  baseKernel = rtBoreLtoV3Kernel;

  scxTestKernel = baseKernel.override {
    pname = "linux-cachyos-rt-bore-lto-scx-test";
    modDirVersion = "\${baseKernel.version}-cachyos-lto-scx-test";
    structuredExtraConfig = with cachyosPkgs.lib.kernel; {
      MAXSMP = cachyosPkgs.lib.mkForce no;
      NR_CPUS = cachyosPkgs.lib.mkForce (option (freeform "128"));
      LOCALVERSION = freeform "-cachyos-lto-scx-test";
    };
  };
in
cachyosKernelHelpers.kernelModuleLLVMOverride (
  cachyosPkgs.linuxKernel.packagesFor scxTestKernel
)
