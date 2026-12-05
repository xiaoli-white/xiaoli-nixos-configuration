{ inputs, pkgs, ... }:
{
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Enable networking
  networking.networkmanager.enable = true;
  programs.nm-applet.enable = true;

  networking.hostName = "xiaoli-nixos";

  networking.firewall.enable = false;

  system.stateVersion = "26.05";
}
