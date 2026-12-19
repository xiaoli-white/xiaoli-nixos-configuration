{ pkgs, ... }:
{
  boot.loader.systemd-boot = {
    enable = true;
    consoleMode = "2";
  };
  boot.loader.timeout = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.supportedFilesystems = [
    "exfat"
    "f2fs"
    "xfs"
    "ntfs3"
    "vfat"
    "btrfs"
    "fuse.sshfs"
  ];
  boot.kernel.sysctl = {
    "fs.inotify.max_user_instances" = 4096;
    "fs.inotify.max_user_watches" = 1048576;
    "fs.inotify.max_queued_events" = 32768;
  };
  boot.kernelParams = [ "nowatchdog" ];
  boot.blacklistedKernelModules = [
    "iTCO_wdt"
    "wdat_wdt"
  ];
  systemd.settings.Manager.RebootWatchdogSec = "0";
}
