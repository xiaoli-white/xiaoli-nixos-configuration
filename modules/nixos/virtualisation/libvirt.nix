{ pkgs, ... }:
{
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
  environment.systemPackages = with pkgs; [
    OVMFFull
  ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModprobeConfig = ''
    options kvm-intel nested=1
  '';
}
