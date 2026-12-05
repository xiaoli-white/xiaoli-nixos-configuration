{ inputs, pkgs, ... }:
{
  fonts = {
    fontconfig.enable = true;
    packages = with pkgs; [
      inputs.monaco-nerd-font.packages.${pkgs.system}.monaco
      noto-fonts-cjk-sans
    ];
  };
}
