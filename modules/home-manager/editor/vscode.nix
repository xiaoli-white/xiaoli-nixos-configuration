{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode-fhs;
    profiles.default.extensions = with pkgs; [
      vscode-extensions.ms-ceintl.vscode-language-pack-zh-hans
      vscode-extensions.ms-python.python
      vscode-marketplace.vscodevim.vim
      vscode-marketplace.redjue.git-commit-plugin
      vscode-marketplace.azemoh.one-monokai
      vscode-extensions.llvm-vs-code-extensions.lldb-dap
      vscode-marketplace.swiftlang.swift-vscode
      vscode-marketplace.mkhl.direnv
      vscode-marketplace.datakurre.devenv
    ];
  };
}
