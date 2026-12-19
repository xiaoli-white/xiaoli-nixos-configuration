{ pkgs, ... }:
{
  services.linyaps.enable = true;

  programs.gpu-screen-recorder.enable = true;
  environment.systemPackages = with pkgs; [
    gparted
    gpu-screen-recorder-gtk

    nautilus
  ];
  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
  };

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "kitty";
  };
}
