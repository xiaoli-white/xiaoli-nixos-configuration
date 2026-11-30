{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode-fhs;
    profiles.default.extensions = with pkgs; [
      vscode-extensions.ms-python.python
      vscode-marketplace.vscodevim.vim
    ];
  };
}
