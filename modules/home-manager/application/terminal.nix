{ pkgs, ... }:
{
  programs.kitty = {
    enable = true;
    settings = {
      window_padding_width = 5;
      hide_window_decorations = "yes";
      background_opacity = "0.7";
      remember_window_size = "no";
      confirm_os_window_close = 0;
      shell = "zsh";
      cursor_trail = 1;
      cursor_shape = "block";
      shell_integration = "no-cursor";
      font_family = "Monaco";
      font_size = "12.5";
    };
    extraConfig = ''
      include dank-theme.conf
      include dank-tabs.conf
    '';
  };
  home.packages = with pkgs; [
    xdg-terminal-exec
  ];
  xdg.configFile."xdg-terminal-exec/xdg-terminal-exec.conf".text = ''
    TERMINAL=kitty --directory
  '';
}
