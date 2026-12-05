{ inputs, pkgs, ... }:
{
  imports = [
    inputs.deepseek-harness.homeModules.default
  ];
  programs.dsh = {
    enable = true;
    profiles.tui = {
      bundles = [ pkgs.dsh.bundles.tui ];
      mode = "managed";
    };
    defaultProfile = "nix-tui";
  };
}
