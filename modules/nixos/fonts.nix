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
  system.fsPackages = with pkgs; [
    bindfs
  ];
  fileSystems."/usr/share/fonts" = {
    device = "/run/current-system/sw/share/X11/fonts";
    fsType = "fuse.bindfs";
    options = [ "resolve-symlinks" ];
  };
}
