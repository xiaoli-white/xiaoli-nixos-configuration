{ pkgs, ... }:
{
  home.packages = with pkgs; [
    microsoft-edge
  ];
  programs.firefox = {
    enable = true;
  };
}
