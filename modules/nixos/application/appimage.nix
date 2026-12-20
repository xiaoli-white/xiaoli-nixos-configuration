{ inputs, pkgs, ... }:
let
  realAppimageRun = pkgs.appimage-run.override {
    extraPkgs =
      pkgs: with pkgs; [
        libepoxy
      ];
  };

  appimageRun = pkgs.writeShellScriptBin "appimage-run" ''
    unset GIO_EXTRA_MODULES
    unset GDK_PIXBUF_MODULE_FILE
    unset GDK_PIXBUF_MODULEDIR
    unset GTK_IM_MODULE_FILE
    unset GTK_MODULES
    unset GTK_PATH
    unset QT_PLUGIN_PATH
    unset QML2_IMPORT_PATH
    unset QTWEBKIT_PLUGIN_PATH
    unset QT_QPA_PLATFORMTHEME

    appimage=""
    for arg in "$@"; do
      case "$arg" in
        -*) continue ;;
        *)
          appimage="$arg"
          break
          ;;
      esac
    done
    if [ -n "$appimage" ]; then
      if [ -d "$appimage.home" ]; then
        export HOME="$(${pkgs.coreutils}/bin/readlink -f -- "$appimage.home")"
      fi
      if [ -d "$appimage.config" ]; then
        export XDG_CONFIG_HOME="$(${pkgs.coreutils}/bin/readlink -f -- "$appimage.config")"
      fi
    fi
    exec ${realAppimageRun}/bin/appimage-run "$@"
  '';

  runAppimageRuntime = pkgs.writeShellScriptBin "run-appimage-runtime" ''
    set -e

    unset GIO_EXTRA_MODULES
    unset GDK_PIXBUF_MODULE_FILE
    unset GDK_PIXBUF_MODULEDIR
    unset GTK_IM_MODULE_FILE
    unset GTK_MODULES
    unset GTK_PATH
    unset QT_PLUGIN_PATH
    unset QML2_IMPORT_PATH
    unset QTWEBKIT_PLUGIN_PATH
    unset QT_QPA_PLATFORMTHEME

    if [ $# -lt 1 ]; then
      echo "Usage: run-appimage-runtime <AppImage> [args...]" >&2
      exit 1
    fi

    readlink="${pkgs.coreutils}/bin/readlink"
    stat="${pkgs.coreutils}/bin/stat"
    sha256sum="${pkgs.coreutils}/bin/sha256sum"
    cut="${pkgs.coreutils}/bin/cut"
    mkdir="${pkgs.coreutils}/bin/mkdir"
    cp="${pkgs.coreutils}/bin/cp"
    chmod="${pkgs.coreutils}/bin/chmod"
    dd="${pkgs.coreutils}/bin/dd"
    mv="${pkgs.coreutils}/bin/mv"
    basename="${pkgs.coreutils}/bin/basename"
    dirname="${pkgs.coreutils}/bin/dirname"

    orig="$($readlink -f -- "$1")"
    shift

    cache_base="''${XDG_CACHE_HOME:-$HOME/.cache}"

    if [ -d "$orig.home" ]; then
      export HOME="$($readlink -f -- "$orig.home")"
    fi
    if [ -d "$orig.config" ]; then
      export XDG_CONFIG_HOME="$($readlink -f -- "$orig.config")"
    fi

    export PATH="/run/wrappers/bin:$PATH"

    meta="$($stat -c '%s:%Y:%i' -- "$orig")"
    key="$(printf '%s\n%s\n' "$orig" "$meta" | $sha256sum | $cut -d' ' -f1)"
    copy_dir="$cache_base/run-appimage-runtime/$key"
    copy="$copy_dir/$($basename -- "$orig")"

    if [ ! -f "$copy" ]; then
      $mkdir -p "$copy_dir"
      tmp="$copy.tmp.$$"
      $cp --reflink=auto -- "$orig" "$tmp"
      $chmod u+w "$tmp"
      printf '\0\0\0' | $dd of="$tmp" bs=1 seek=8 conv=notrunc status=none
      $chmod +x "$tmp"
      $mv -f -- "$tmp" "$copy"
    fi

    exec -a "$orig" "$copy" "$@"
  '';
in
{
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = appimageRun;
  };
  environment.systemPackages = with pkgs; [
    inputs.app-manager.packages.${pkgs.system}.default
    bubblewrap
    xdg-dbus-proxy
    squashfuse
    dwarfs
    squashfs-tools
    (pkgs.makeDesktopItem {
      name = "appimage-run";
      desktopName = "appimage-run";
      genericName = "AppImage Runner";
      comment = "Run AppImage with appimage-run";
      exec = "appimage-run %f";
      tryExec = "appimage-run";
      icon = "application-x-executable";
      terminal = false;
      categories = [ "Utility" ];
      mimeTypes = [
        "application/vnd.appimage"
        "application/x-iso9660-appimage"
      ];
    })
    runAppimageRuntime
    (pkgs.makeDesktopItem {
      name = "run-appimage-runtime";
      desktopName = "Run AppImage with Runtime";
      genericName = "AppImage Runtime Runner";
      comment = "Run an AppImage directly with its embedded runtime";
      exec = "run-appimage-runtime %f";
      tryExec = "run-appimage-runtime";
      icon = "application-x-executable";
      terminal = false;
      categories = [ "Utility" ];
      mimeTypes = [
        "application/vnd.appimage"
        "application/x-iso9660-appimage"
      ];
    })
  ];
}
