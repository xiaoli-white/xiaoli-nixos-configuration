{ inputs, ... }:
{
  nixpkgs = {
    overlays = [
      inputs.self.overlays.additions
      inputs.self.overlays.modifications
    ];
  };

  home = {
    username = "xiaoli";
    homeDirectory = "/home/xiaoli";
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "xiaoli-white";
      user.email = "xiaoli-white-public@outlook.com";
      core.editor = "nvim";
      init.defaultBranch = "main";
      credential.helper = "!gh auth git-credential";
    };
  };

  home.sessionPath = [ "$HOME/.local/bin" ];
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
}
