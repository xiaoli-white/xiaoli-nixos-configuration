{ pkgs, ... }:
{
  home.packages = with pkgs; [
    chezmoi
    matugen
    ripgrep
  ];
  home.pointerCursor = {
    enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
    };
  };
  dconf = {
    enable = true;
  };
}
