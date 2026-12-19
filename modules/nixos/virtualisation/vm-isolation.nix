{ ... }:
{
  virtualisation.vm-isolation-scripts = {
    enable = true;
    gpuPciIds = [
      "0000:01:00.0"
      "0000:01:00.1"
    ];
    hostCpus = "16-31";
    allCpus = "0-31";
    hugepage = {
      size = "2048kB";
      count = 8192;
    };
  };
}
