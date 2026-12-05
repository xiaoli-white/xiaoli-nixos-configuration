{ inputs, ... }:
{
  imports = [
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];
  services.flatpak = {
    enable = true;
    uninstallUnmanaged = true;
    remotes = [
      {
        name = "flathub";
        location = "https://mirror.sjtu.edu.cn/flathub";
      }
    ];
    packages = [
      #"io.github.Predidit.Kazumi"
      #"io.gitlab.theevilskeleton.Upscaler"
      #"com.github.unrud.VideoDownloader"
      #"io.github.ilya_zlobintsev.LACT"
      #"com.github.tchx84.Flatseal"
    ];
  };
}
