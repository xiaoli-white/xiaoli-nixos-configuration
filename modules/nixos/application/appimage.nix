{ inputs, pkgs, ... }:
{
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs =
        pkgs: with pkgs; [
          libepoxy
        ];
    };
  };
  environment.systemPackages = with pkgs; [
    gearlever
    inputs.app-manager.packages.${pkgs.system}.default
  ];
}
