{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wpsoffice-cn
    libreoffice-qt
    #    texliveFull
    texstudio
  ];
}
