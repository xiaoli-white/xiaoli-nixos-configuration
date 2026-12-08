{ pkgs, ... }:
{
  imports = [
    ./vm-isolation-scripts.nix
  ];

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
      vhostUserPackages = with pkgs; [ virtiofsd ];
    };
  };
  systemd.services.libvirt-guests.environment = {
    LANG = "C";
    LC_ALL = "C";
  };
  programs.virt-manager.enable = true;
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
  virtualisation.virtualbox.host = {
    enable = true;
    enableExtensionPack = true;
  };
  users.extraGroups.vboxusers.members = [ "user-with-access-to-virtualbox" ];

  virtualisation.docker = {
    enable = true;
    daemon.settings = {
    };
  };
  virtualisation.podman = {
    enable = true;
    defaultNetwork.settings = {
      dns_enabled = true;
    };
  };
  environment.systemPackages = with pkgs; [
    podman-compose
    OVMFFull
  ];

  users.users.xiaoli.extraGroups = [
    "libvirtd"
    "kvm"
    "docker"
    "wheel"
  ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModprobeConfig = ''
    options kvm-intel nested=1
  '';
}
