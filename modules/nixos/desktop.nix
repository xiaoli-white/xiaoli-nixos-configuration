{ inputs, pkgs, ... }:
{
  imports = [
    inputs.qtengine.nixosModules.default
    inputs.umbriel.nixosModules.default
    inputs.dms.nixosModules.dank-material-shell
  ];
  programs.umbriel.enable = true;
  services.xserver.desktopManager.runXdgAutostartIfNone = true;
  programs.xwayland.enable = true;
  programs.qtengine.enable = true;
  environment.systemPackages = with pkgs; [
    polkit_gnome
  ];
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.coreutils}/bin/env LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 ${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session";
        user = "greeter";
      };
    };
  };
  programs.dank-material-shell = {
    enable = true;
    systemd = {
      enable = true;
      restartIfChanged = true;
    };
  };
}
