{
  config,
  lib,
  pkgs,
  self,
  ...
}:
let
  clash-verge-rev = pkgs.callPackage "${self}/pkgs/clash-verge-rev.nix" { };
in
{
  imports = [
    ./appimage.nix
    ./flclash.nix
    ./im.nix
  ];
  services.linyaps.enable = true;

  programs.gpu-screen-recorder.enable = true;
  environment.systemPackages = with pkgs; [
    gparted
    gpu-screen-recorder-gtk

    nautilus
  ];
  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
  };

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "kitty";
  };

  boot.kernelModules = [ "tun" ];
  programs.clash-verge = {
    enable = true;
    package = clash-verge-rev;
    tunMode = true;
    serviceMode = true;
  };
  systemd.services.clash-verge =
    lib.mkIf (config.programs.clash-verge.enable && config.programs.clash-verge.serviceMode)
      {
        aliases = [ "clash-verge-service.service" ];

        serviceConfig = {
          CapabilityBoundingSet = lib.mkForce [
            "CAP_NET_ADMIN"
            "CAP_NET_RAW"
            "CAP_SYS_ADMIN"
            "CAP_DAC_OVERRIDE"
            "CAP_SETUID"
            "CAP_SETGID"
            "CAP_CHOWN"
            "CAP_MKNOD"
            "CAP_FOWNER"
          ];

          SystemCallFilter = lib.mkForce [
            "~@aio @clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @pkey @raw-io @reboot @sandbox @swap @timer"
          ];

          ExecStartPre = [
            "${pkgs.coreutils}/bin/install -d -m 0700 -o root -g root /var/lib/clash-verge-service/cores"
            "${pkgs.coreutils}/bin/install -Dpm550 ${clash-verge-rev}/bin/verge-mihomo /var/lib/clash-verge-service/cores/verge-mihomo"
            "${pkgs.coreutils}/bin/install -Dpm550 ${clash-verge-rev}/bin/verge-mihomo-alpha /var/lib/clash-verge-service/cores/verge-mihomo-alpha"
          ];
        };
      };

  programs.flclash = {
    enable = true;
    tunMode = true;
    serviceMode = true;
    autoStart = false;
  };
}
