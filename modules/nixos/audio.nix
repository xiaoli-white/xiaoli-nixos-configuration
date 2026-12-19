{ pkgs, ... }:
{
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  security.rtkit.enable = true;
  environment.systemPackages = with pkgs; [
    sof-firmware
    alsa-ucm-conf
    alsa-firmware
  ];
}
