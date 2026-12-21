{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode-fhs;
    profiles.default = {
      mutableUserSettings = true;
      userSettings = {
        "editor.fontFamily" = "Monaco";
        "git.confirmSync" = false;
        "chat.disableAIFeatures" = true;
        "workbench.colorTheme" = "One Monokai";
        "GitCommitPlugin.MaxSubjectCharacters" = 500;
      };
      extensions = with pkgs; [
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
  };
}
