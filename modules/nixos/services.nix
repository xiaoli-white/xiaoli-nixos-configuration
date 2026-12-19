{ ... }:
{
  programs.dconf.enable = true;
  services.timesyncd.enable = true;
  services.logind.settings.Login.HandlePowerKey = "ignore";
  services.printing.enable = true;
  services.upower.enable = true;
}
