{ inputs, pkgs, ... }:
{
  fonts = {
    fontconfig.enable = true;
    packages = [
      inputs.monaco-nerd-font.packages.${pkgs.system}.monaco
    ];
  };
}
