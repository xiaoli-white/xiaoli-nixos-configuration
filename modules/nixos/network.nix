{ pkgs, ... }:
{
  networking.networkmanager.enable = true;
  programs.nm-applet.enable = true;
  networking.hostName = "xiaoli-nixos";
  networking.firewall = {
    enable = false;
    checkReversePath = "loose";
  };
  environment.systemPackages = with pkgs; [
    nettools
  ];
}
