{ ... }:
{
  programs.dconf.enable = true;
  services.timesyncd.enable = true;
  services.logind.settings.Login.HandlePowerKey = "ignore";
  services.upower.enable = true;
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
