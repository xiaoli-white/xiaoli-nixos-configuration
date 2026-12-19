# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{ inputs, ... }:
{
  imports = [
    # Import your generated (nixos-generate-config) hardware configuration
    ./hardware-configuration.nix

    ../modules/nixos/application
    ../modules/nixos/audio.nix
    ../modules/nixos/bluetooth.nix
    ../modules/nixos/boot.nix
    ../modules/nixos/desktop.nix
    ../modules/nixos/fonts.nix
    ../modules/nixos/hardware
    ../modules/nixos/input-method.nix
    ../modules/nixos/locale.nix
    ../modules/nixos/network.nix
    ../modules/nixos/nix-ld.nix
    ../modules/nixos/nix.nix
    ../modules/nixos/packages.nix
    ../modules/nixos/services.nix
    ../modules/nixos/storage.nix
    ../modules/nixos/system.nix
    ../modules/nixos/users.nix
    ../modules/nixos/virtualisation
  ];
}
