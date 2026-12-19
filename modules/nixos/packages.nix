{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    devenv
    kmod
    nettools
    file
    wget
    curl
    unzip
    pciutils
    psmisc
    tldr
    man
    man-pages
    man-pages-posix
    bubblewrap
  ];
}
