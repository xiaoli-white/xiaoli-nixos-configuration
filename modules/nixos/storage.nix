{ pkgs, ... }:
{
  programs.fuse = {
    userAllowOther = true;
    mountMax = 2000;
  };
  services.snapper = {
    configs = {
      home = {
        SUBVOLUME = "/home";
        FSTYPE = "btrfs";

        SYNC_ACL = true;

        TIMELINE_CREATE = false;
        TIMELINE_CLEANUP = false;

        TIMELINE_MIN_AGE = 1800;
        TIMELINE_LIMIT_HOURLY = 24;
        TIMELINE_LIMIT_DAILY = 14;
        TIMELINE_LIMIT_WEEKLY = 0;
        TIMELINE_LIMIT_MONTHLY = 10;
        TIMELINE_LIMIT_YEARLY = 10;

        NUMBER_CLEANUP = true;
        NUMBER_MIN_AGE = 1800;
        NUMBER_LIMIT = 50;
        NUMBER_LIMIT_IMPORTANT = 10;
      };
    };
  };
  services.envfs.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  environment.systemPackages = with pkgs; [
    fuse
    fuse3
  ];
}
