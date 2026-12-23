# Host-agnostic extraction of the sched_ext loader configuration.
# The original host option lived at config.kumutuk.host.schedScheduler.
{ config, lib, ... }:
{
  options.services.cachyosScx.scheduler = lib.mkOption {
    type = lib.types.enum [
      "scx_bpfland"
      "scx_lavd"
      "scx_rusty"
      "scx_flash"
      "scx_p2pq"
      "scx_cake"
    ];
    default = "scx_bpfland";
    description = ''
      sched_ext policy selected by scx-loader. Stopping sched_ext returns
      scheduling to the kernel BORE/EEVDF fallback.
    '';
  };

  config.services.scx-loader = {
    enable = true;
    config.default_sched = config.services.cachyosScx.scheduler;
  };
}
