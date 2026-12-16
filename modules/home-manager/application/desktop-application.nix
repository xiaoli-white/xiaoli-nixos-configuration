{ pkgs, ... }:
{
  home.packages = with pkgs; [
    baobab
    bottles
    file-roller
    gnome-calculator
    gnome-logs
    kdePackages.kdenlive
    mission-center
    qdirstat
    scrcpy
    wdisplays
    libnotify
    satty
    brightnessctl
    gnome-calendar
    gnome-music
    decibels
    curtail
    switcheroo
    komikku
    wordbook
    shortwave
    handbrake
    gdu
    menulibre
    libva-utils
    kdePackages.partitionmanager
    yazi
    moonlight-qt
    kdePackages.gwenview
  ];
  programs.mpv = {
    enable = true;
    config = {
      keep-open = "yes";
      hwdec = "auto-safe";
      gpu-api = "vulkan";
      vo = "gpu-next";
    };
  };

  services.easyeffects = {
    enable = true;
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "Default";
      theme_background = false;
    };
  };

  programs.htop = {
    enable = true;
    settings = {

    };
  };

  programs.prismlauncher = {
    enable = true;
  };
  programs.aria2 = {
    enable = true;
    settings = {
      continue = true;
    };
  };
  programs.keepassxc = {
    enable = true;
    settings.Browser.UpdateBinaryPath = false;
  };

  programs.imv.enable = true;
}
