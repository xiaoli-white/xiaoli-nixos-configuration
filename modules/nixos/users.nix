{ pkgs, ... }:
{
  users.defaultUserShell = pkgs.zsh;
  users.users = {
    xiaoli = {
      isNormalUser = true;
      description = "xiaoli";
      extraGroups = [
        "docker"
        "kvm"
        "libvirtd"
        "networkmanager"
        "vboxusers"
        "wheel"
      ];
      packages = with pkgs; [ ];
    };
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
    };
  };

  programs.git.enable = true;
  programs.zsh.enable = true;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
}
