{ pkgs, ... }:
{
  imports = [
    ./appimage.nix
    ./im.nix
  ];
  services.linyaps.enable = true;
  environment.systemPackages = with pkgs; [
    gparted
    gpu-screen-recorder-gtk
  ];
  programs.gpu-screen-recorder.enable = true;
}
