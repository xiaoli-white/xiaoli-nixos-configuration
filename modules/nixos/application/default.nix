{
  config,
  lib,
  pkgs,
  ...
}:
let
  clashVergeVersion = "2.5.10";

  clash-verge-rev = pkgs.stdenv.mkDerivation rec {
    pname = "clash-verge-rev";
    version = clashVergeVersion;

    src = pkgs.fetchurl {
      url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${version}/Clash.Verge_${version}_amd64.deb";
      hash = "sha256-rdhWSBG6TSMF2kQyiNI6JsXtGWdLZ2oLtYuZ7E99E88=";
    };

    icon = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/clash-verge-rev/clash-verge-rev/v${version}/src-tauri/icons/icon.png";
      hash = "sha256-7gRzmgSVZONMf+5PzGSfbdGVWYxkW/BhwWluMJnWewg=";
    };

    dontWrapGApps = true;

    nativeBuildInputs = [
      pkgs.dpkg
      pkgs.autoPatchelfHook
      pkgs.wrapGAppsHook3
    ];

    buildInputs = with pkgs; [
      gtk3
      webkitgtk_4_1
      libsoup_3
      libayatana-appindicator
      openssl
      glib
      gdk-pixbuf
      cairo
      pango
      atk
      dbus
      alsa-lib
      libxkbcommon
      libX11
    ];

    unpackPhase = ''
      runHook preUnpack
      dpkg-deb --fsys-tarfile $src | tar -x
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p $out
      cp -a usr/. $out/

      rm -f $out/bin/clash-verge-service-install \
            $out/bin/clash-verge-service-uninstall

      mv "$out/share/applications/Clash Verge.desktop" \
         "$out/share/applications/clash-verge.desktop"

      install -Dm644 ${icon} \
        $out/share/icons/hicolor/256x256/apps/clash-verge.png

      runHook postInstall
    '';

    postFixup = ''
      wrapProgram $out/bin/clash-verge \
        ''${gappsWrapperArgs[@]} \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
        --prefix PATH : "${lib.makeBinPath [ pkgs.glib.bin ]}"
    '';

    meta = with lib; {
      description = "Clash GUI based on Tauri (prebuilt 2.5.10 release)";
      homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
      license = licenses.gpl3Only;
      mainProgram = "clash-verge";
      platforms = [ "x86_64-linux" ];
      sourceProvenance = [ sourceTypes.binaryNativeCode ];
    };
  };
in
{
  imports = [
    ./appimage.nix
    ./im.nix
  ];
  services.linyaps.enable = true;

  programs.gpu-screen-recorder.enable = true;
  environment.systemPackages = with pkgs; [
    gparted
    gpu-screen-recorder-gtk

    nautilus
  ];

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
}
