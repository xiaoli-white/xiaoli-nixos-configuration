{ pkgs, ... }:
{
  home.packages = with pkgs; [
    cloc
    fastfetch
    lazygit
    tokei
    sox
  ];
}
