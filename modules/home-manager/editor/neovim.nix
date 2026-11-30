{ lib, pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      gcc
      gnumake
      tree-sitter
      nodejs
      ripgrep
      fd
      fzf
      lazygit
      go
      python3
      luajit
      rustc
      cargo
      nixfmt
      nixd
      statix
    ];
  };
  xdg.configFile."nvim/init.lua".enable = lib.mkForce false;
}
