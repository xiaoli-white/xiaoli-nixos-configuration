{
  lib,
  stdenv,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  wrapGAppsHook3,
  makeWrapper,
  perl,
  gtk3,
  glib,
  gdk-pixbuf,
  cairo,
  pango,
  atk,
  harfbuzz,
  libX11,
  libxkbcommon,
  alsa-lib,
  libsecret,
  libayatana-appindicator,
  openssl,
  dbus,
}:
let
  version = "0.9.6";
  # The Core hash is embedded in FlClashHelperService and manifest.json.
  # autoPatchelfHook changes the Core binary, so the hash is rewritten in
  # postFixup to keep the Helper's integrity check working.
  upstreamCoreHash = "15288884d553803db751a2fbcad40c3c8b815b145f32002c3a4bb86b76a613f6";
in
stdenv.mkDerivation rec {
  pname = "flclash";
  inherit version;

  src = fetchurl {
    url = "https://github.com/concord-net/FlClash/releases/download/v${version}/FlClash-${version}-linux-amd64.deb";
    hash = "sha256-5evoepEy8BkieWygw2vryPV6Zp5myFPsLl5Qr6zu0jk=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    wrapGAppsHook3
    makeWrapper
    perl
  ];

  buildInputs = [
    gtk3
    glib
    gdk-pixbuf
    cairo
    pango
    atk
    harfbuzz
    libX11
    libxkbcommon
    alsa-lib
    libsecret
    libayatana-appindicator
    openssl
    dbus
  ];

  dontWrapGApps = true;
  dontAutoPatchelf = true;
  autoPatchelfIgnoreMissingDeps = [ "libjvm.so" ];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb --fsys-tarfile $src | tar -x
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt $out/bin $out/share/applications $out/share/icons/hicolor/256x256/apps
    cp -a opt/FlClash $out/opt/FlClash

    install -Dm644 usr/share/applications/FlClash.desktop \
      $out/share/applications/flclash.desktop
    install -Dm644 $out/opt/FlClash/data/flutter_assets/assets/images/icon.png \
      $out/share/icons/hicolor/256x256/apps/FlClash.png

    runHook postInstall
  '';

  postFixup = ''
    runHook prePostFixup

    autoPatchelf $out

    makeWrapper $out/opt/FlClash/FlClash $out/bin/FlClash \
      "''${gappsWrapperArgs[@]}" \
      --prefix LD_LIBRARY_PATH : "$out/opt/FlClash/lib:${lib.makeLibraryPath buildInputs}"

    newCoreHash=$(sha256sum $out/opt/FlClash/FlClashCore | cut -d' ' -f1)
    perl -0777 -pi -e "s/\Q${upstreamCoreHash}\E/$newCoreHash/g" \
      $out/opt/FlClash/FlClashHelperService
    perl -0777 -pi -e "s/\Q${upstreamCoreHash}\E/$newCoreHash/g" \
      $out/opt/FlClash/manifest.json

    grep -aq "$newCoreHash" $out/opt/FlClash/FlClashHelperService \
      || { echo "failed to write Core hash into FlClashHelperService" >&2; exit 1; }
    grep -aq "$newCoreHash" $out/opt/FlClash/manifest.json \
      || { echo "failed to write Core hash into manifest.json" >&2; exit 1; }

    runHook postPostFixup
  '';

  meta = with lib; {
    description = "Multi-platform proxy client based on the Concord core";
    homepage = "https://github.com/concord-net/FlClash";
    license = licenses.gpl3Only;
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "FlClash";
  };
}
