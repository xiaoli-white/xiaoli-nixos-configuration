{ pkgs, ... }:
{
  imports = [
    ./graphic.nix
  ];
  environment.systemPackages = with pkgs; [
    nethogs
    lm_sensors
  ];
  services.power-profiles-daemon.enable = true;
  powerManagement.enable = true;
  services.asusd.enable = true;
}
