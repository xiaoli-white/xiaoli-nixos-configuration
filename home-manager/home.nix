# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{ ... }:
{
  imports = [
    ../modules/home-manager/application
    ../modules/home-manager/base.nix
    ../modules/home-manager/bat.nix
    ../modules/home-manager/desktop.nix
    ../modules/home-manager/develop.nix
    ../modules/home-manager/editor
    ../modules/home-manager/input-method.nix
    ../modules/home-manager/packages.nix
    ../modules/home-manager/tmux.nix
    ../modules/home-manager/virtualisation.nix
    ../modules/home-manager/zsh
  ];
}
