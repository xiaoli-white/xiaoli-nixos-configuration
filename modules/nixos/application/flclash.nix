{
  config,
  lib,
  pkgs,
  self,
  ...
}:
let
  cfg = config.programs.flclash;
  ownerUid =
    if (config.users.users.${cfg.user}.uid or null) != null then
      config.users.users.${cfg.user}.uid
    else
      1000;
  ownerGid = config.users.groups.${cfg.group}.gid;
  helperEnabled = cfg.serviceMode || cfg.tunMode;
in
{
  options.programs.flclash = {
    enable = lib.mkEnableOption "FlClash";

    package = lib.mkOption {
      type = lib.types.package;
      description = "The FlClash package to use.";
      default = pkgs.callPackage "${self}/pkgs/flclash.nix" { };
      defaultText = lib.literalExpression "pkgs.callPackage \${self}/pkgs/flclash.nix { }";
    };

    serviceMode = lib.mkEnableOption "FlClash Helper service mode" // {
      description = ''
        Whether to enable the FlClash Helper systemd service.

        The Helper runs the Core with the privileges required by TUN mode.
      '';
    };

    tunMode = lib.mkEnableOption "" // {
      description = ''
        Whether to configure the system for TUN mode.

        Enables the Helper service, loads the `tun` kernel module and sets
        reverse path filtering to loose instead of strict.
      '';
    };

    autoStart = lib.mkEnableOption "FlClash auto launch";

    user = lib.mkOption {
      type = lib.types.str;
      description = ''
        User allowed to control the FlClash Helper (and its Core).
      '';
      default = "xiaoli";
      example = "alice";
    };

    group = lib.mkOption {
      type = lib.types.str;
      description = ''
        Group the FlClash Helper service runs as and owns its socket with.

        Note that FlClash only authorizes the configured `user` to control
        the Helper, even if other users can reach the socket.
      '';
      default = "users";
      example = "networkmanager";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
      (lib.mkIf cfg.autoStart (
        pkgs.makeAutostartItem {
          name = "flclash";
          package = cfg.package;
        }
      ))
    ];

    boot.kernelModules = lib.mkIf cfg.tunMode [ "tun" ];

    assertions = [
      {
        assertion =
          cfg.tunMode
          ->
            config.networking.firewall.checkReversePath != true
            && config.networking.firewall.checkReversePath != "strict";
        message = ''
          {option}`programs.flclash.tunMode` requires {option}`networking.firewall.checkReversePath`
          to be set to `false` or `"loose"`.
        '';
      }
    ];

    networking.firewall.checkReversePath = lib.mkIf cfg.tunMode (lib.mkDefault "loose");

    systemd.services.flclash-helper = lib.mkIf helperEnabled {
      enable = true;
      description = "FlClash Helper starts the FlClash Core with the privileges TUN mode needs";
      wantedBy = [ "multi-user.target" ];
      after = [
        "nftables.service"
        "iptables.service"
      ];
      unitConfig = {
        StartLimitIntervalSec = 60;
        StartLimitBurst = 5;
      };
      serviceConfig = {
        Type = "simple";
        ExecStart = "${cfg.package}/opt/FlClash/FlClashHelperService";
        Restart = "on-failure";
        RestartSec = 5;
        Group = cfg.group;
        Environment = [
          "FLCLASH_HELPER_OWNER_UID=${toString ownerUid}"
          "FLCLASH_HELPER_OWNER_GID=${toString ownerGid}"
        ];
        RuntimeDirectory = "flclash";
        RuntimeDirectoryMode = "0755";
      };
    };
  };
}
