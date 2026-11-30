{ pkgs, ... }:
{
  home.packages = with pkgs; [
    bottles
    file-roller
    gnome-calculator
    gnome-logs
    kdePackages.kdenlive
    localsend
    mission-center
    nautilus
    qdirstat
    scrcpy
    wdisplays
    libnotify
    satty
    bazaar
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
    btrfs-assistant
    kdePackages.partitionmanager
    yazi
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
}
