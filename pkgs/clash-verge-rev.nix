{
  lib,
  pkgs,
  stdenv,
  fetchurl,
  ...
}:
let
  clashVergeVersion = "2.5.10";
in
stdenv.mkDerivation rec {
  pname = "clash-verge-rev";
  version = clashVergeVersion;

  src = fetchurl {
    url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${version}/Clash.Verge_${version}_amd64.deb";
    hash = "sha256-rdhWSBG6TSMF2kQyiNI6JsXtGWdLZ2oLtYuZ7E99E88=";
  };

  icon = fetchurl {
    url = "https://raw.githubusercontent.com/clash-verge-rev/clash-verge-rev/v${version}/src-tauri/icons/icon.png";
    hash = "sha256-7gRzmgSVZONMf+5PzGSfbdGVWYxkW/BhwWluMJnWewg=";
  };

  dontWrapGApps = true;

  nativeBuildInputs = with pkgs; [
    dpkg
    autoPatchelfHook
    wrapGAppsHook3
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
}
