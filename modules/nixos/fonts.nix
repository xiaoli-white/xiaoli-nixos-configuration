{ inputs, pkgs, ... }:
{
  fonts = {
    fontconfig = {
      enable = true;
      defaultFonts = {
        sansSerif = [
          "Monaco"
          "Noto Sans CJK SC"
        ];
        serif = [
          "Monaco"
          "Noto Sans CJK SC"
        ];
        monospace = [
          "Monaco"
          "Noto Sans CJK SC"
        ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
    packages = with pkgs; [
      inputs.monaco-nerd-font.packages.${pkgs.system}.monaco
      noto-fonts-cjk-sans
    ];
  };
}
