{ inputs, pkgs, ... }:
{
  imports = [
    inputs.linuxqq-wayland-fix.nixosModules.default
  ];
  environment.systemPackages = with pkgs; [
    wechat
  ];
  programs.linuxqq-wayland-fix.enable = true;
}
