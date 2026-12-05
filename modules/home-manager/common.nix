{ pkgs, ... }:
{
  home.packages = with pkgs; [
    chezmoi
    matugen
    ripgrep
    tree
  ];
  home.pointerCursor = {
    enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };
  dconf = {
    enable = true;
  };
  xdg.dataFile."fcitx5/rime/default.custom.yaml".text = ''
    patch:
      schema_list:
        - schema: rime_ice
        - schema: double_pinyin_flypy
      menu/page_size: 9
  '';
  xdg.dataFile."fcitx5/rime/double_pinyin_flypy.custom.yaml".text = ''
    patch:
      translator/preedit_format: []
  '';

  programs.tmux = {
    enable = true;
    clock24 = true;
    plugins = with pkgs.tmuxPlugins; [
    ];
    extraConfig = ''
      set -g mouse on
    '';
  };
  programs.bat = {
    enable = true;
    extraPackages = with pkgs.bat-extras; [
      batman
      batgrep
    ];
  };
  qt = {
    enable = true;
    platformTheme.name = "qtengine";
  };
}
