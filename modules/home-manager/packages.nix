{ pkgs, ... }:
{
  home.packages = with pkgs; [
    chezmoi
    gh
    matugen
    ripgrep
    tree
  ];
}
