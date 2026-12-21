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
  version = "0.9.7";
in
stdenv.mkDerivation rec {
  pname = "flclash";
  inherit version;

  src = fetchurl {
    url = "https://github.com/concord-net/FlClash/releases/download/v${version}/FlClash-${version}-linux-amd64.deb";
    hash = "sha256-5Kb0Dnf9TYZTyYZ1AS8ikGAuivc73g9uN1DGLedAqZk=";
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

    install -Dm644 usr/share/applications/*.desktop \
      $out/share/applications/flclash.desktop
    install -Dm644 $out/opt/FlClash/data/flutter_assets/assets/images/icon.png \
      $out/share/icons/hicolor/256x256/apps/FlClash.png

    runHook postInstall
  '';

  postFixup = ''
    runHook prePostFixup

    # The Core hash is embedded in FlClashHelperService and manifest.json.
    # autoPatchelf changes the Core binary, so capture the upstream hash
    # before patching and rewrite the embedded hash afterwards.
    upstreamCoreHash=$(sha256sum $out/opt/FlClash/FlClashCore | cut -d' ' -f1)

    autoPatchelf $out

    makeWrapper $out/opt/FlClash/FlClash $out/bin/FlClash \
      "''${gappsWrapperArgs[@]}" \
      --prefix LD_LIBRARY_PATH : "$out/opt/FlClash/lib:${lib.makeLibraryPath buildInputs}"

    newCoreHash=$(sha256sum $out/opt/FlClash/FlClashCore | cut -d' ' -f1)
    for file in FlClashHelperService manifest.json; do
      grep -aq "$upstreamCoreHash" "$out/opt/FlClash/$file" \
        || { echo "upstream Core hash $upstreamCoreHash not found in $file" >&2; exit 1; }
      perl -0777 -pi -e "s/\Q$upstreamCoreHash\E/$newCoreHash/g" "$out/opt/FlClash/$file"
      grep -aq "$newCoreHash" "$out/opt/FlClash/$file" \
        || { echo "failed to write Core hash into $file" >&2; exit 1; }
    done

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
