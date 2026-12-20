{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cachix
    devenv
    wget
    curl
    unzip
    tldr
    man
    man-pages
    man-pages-posix
  ];
}
