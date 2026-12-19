{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    inputs.umbriel.homeModules.default
  ];
  programs.umbriel = {
    enable = true;
    settings = {
      general = {
        mod_key = "Super";
        show_cheatsheet = false;
        autostart = [
          "xhost +si:localuser:root"
          "~/.config/scripts/executable_screenshot-sound.sh"
          # "xrdb ~/.Xresources"
        ];
        xwayland = true;
        xwayland_native_resolution = false;
        xwayland_xsettings = true;
      };

      environment = {
        QT_QPA_PLATFORMTHEME = "qtengine";
        QS_ICON_THEME = "Adwaita";
        LC_CTYPE = "en_US.UTF-8";
        XMODIFIERS = "@im=fcitx";
        LANG = "zh_CN.UTF-8";
      };

      drm = {
        ignored_devices = [
          "/dev/dri/by-path/pci-0000:01:00.0-card"
          "/dev/dri/by-path/pci-0000:01:00.0-render"
        ];
      };

      input = {
        keyboard = {
          numlock_toggle = true;
        };
        touchpad = {
          tap = true;
          natural_scroll = true;
          disable_while_typing = true;
          sensitivity = 0.0;
        };
        mouse = {
          sensitivity = 0.0;
        };
        cursor = {
          size = 22;
        };
      };

      output = {
        "AU Optronics B160QAN02.7  Unknown" = {
          mode = "2560x1600@165";
          position = [
            0
            0
          ];
          scale = 1.5;
          vrr = "fullscreen";
        };
      };

      workspaces = {
        back_and_forth = false;
        empty_above = false;
      };

      layout = {
        mode = "scrolling";
        gap = 4;
        extent_presets = [
          0.33333
          0.5
          0.66667
        ];
        client_maximize = "column";
        scrolling = {
          default_extent_fraction = 0.5;
          center_focused = "never";
        };
      };

      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        outer_border_width = 0;
        corner_radius = 12;
        drag_opacity = 0.75;
        opaque_fullscreen = true;
        shadow = {
          enabled = true;
          softness = 30;
          offset_x = 0;
          offset_y = 5;
        };
        blur = {
          radius = 3;
        };
      };

      colors = {
        insert_hint = "#b5c4ff80";
        shadow = "#00000070";
        border = {
          focused = "#b5c4ffff";
          unfocused = "#8f909aff";
        };
      };

      animation = {
        enabled = true;
      };

      keybinds = {
        "Mod+Shift+Backslash" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };
        "Mod+Alt+L" = "spawn dms ipc call lock lock";
        "Mod+Alt+P" = "spawn dms ipc call lock lock";
        "Mod+Alt+V" = "spawn dms ipc call clipboard toggle";
        "Mod+Alt+W" = "spawn dms ipc call dankdash wallpaper";
        "Mod+Alt+Space" = "spawn dms ipc call spotlight toggle";
        "Mod+F2" = "spawn dms ipc call settings focusOrToggle";
        "Mod+Y" = "spawn dms ipc call dankdash wallpaper";
        "Mod+Z" = "spawn dms ipc call spotlight toggle";
        "Mod+Space" = "spawn dms ipc call spotlight toggle";
        "Mod+X" = "spawn dms ipc call processlist focusOrToggle";

        "Mod+E" = "spawn env GSK_RENDERER=gl nautilus --new-window";
        "Mod+Alt+E" = "spawn thunar";
        "Mod+B" = "spawn microsoft-edge-stable";
        "Mod+F1" = "spawn pkill fcitx5 || fcitx5";
        "Mod+Shift+S" = "spawn ~/.config/scripts/satty_from_clipboard.sh";
        "Mod+Slash" = "spawn ${pkgs.kitty}/bin/kitty --single-instance --class quickterminal";
        "Mod+T" = "spawn ${pkgs.kitty}/bin/kitty --single-instance";

        "Mod+Escape" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };
        "Mod+Shift+E" = "session-quit";
        "Mod+Shift+Slash" = "cheatsheet-open";
        "Mod+Shift+P" = "spawn umbriel msg dpms-off";

        "XF86AudioLowerVolume" = {
          action = "spawn dms ipc call audio decrement 3";
          allow_when_locked = true;
        };
        "XF86AudioMicMute" = {
          action = "spawn dms ipc call mic mute";
          allow_when_locked = true;
        };
        "XF86AudioMute" = {
          action = "spawn dms ipc call audio mute";
          allow_when_locked = true;
        };
        "XF86AudioNext" = {
          action = "spawn dms ipc call media next";
          allow_when_locked = true;
        };
        "XF86AudioPause" = {
          action = "spawn dms ipc call media toggle";
          allow_when_locked = true;
        };
        "XF86AudioPlay" = {
          action = "spawn dms ipc call media toggle";
          allow_when_locked = true;
        };
        "XF86AudioPrev" = {
          action = "spawn dms ipc call media previous";
          allow_when_locked = true;
        };
        "XF86AudioRaiseVolume" = {
          action = "spawn dms ipc call audio increment 3";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = "spawn dms ipc call brightness decrement 5";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = "spawn dms ipc call brightness increment 5";
          allow_when_locked = true;
        };

        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";

        "Mod+Ctrl+1" = "column-move-to-workspace 1";
        "Mod+Ctrl+2" = "column-move-to-workspace 2";
        "Mod+Ctrl+3" = "column-move-to-workspace 3";
        "Mod+Ctrl+4" = "column-move-to-workspace 4";
        "Mod+Ctrl+5" = "column-move-to-workspace 5";
        "Mod+Ctrl+6" = "column-move-to-workspace 6";
        "Mod+Ctrl+7" = "column-move-to-workspace 7";
        "Mod+Ctrl+8" = "column-move-to-workspace 8";
        "Mod+Ctrl+9" = "column-move-to-workspace 9";

        "Mod+Ctrl+I" = "column-move-to-workspace-previous";
        "Mod+Ctrl+U" = "column-move-to-workspace-next";
        "Mod+Ctrl+Shift+WheelUp" = {
          action = "column-move-to-workspace-previous";
          cooldown_ms = 150;
        };
        "Mod+Ctrl+Shift+WheelDown" = {
          action = "column-move-to-workspace-next";
          cooldown_ms = 150;
        };

        "Mod+I" = "workspace-previous";
        "Mod+U" = "workspace-next";
        "Mod+Page_Up" = "workspace-previous";
        "Mod+Page_Down" = "workspace-next";
        "Mod+Shift+WheelUp" = {
          action = "workspace-previous";
          cooldown_ms = 150;
        };
        "Mod+Shift+WheelDown" = {
          action = "workspace-next";
          cooldown_ms = 150;
        };

        "Mod+Shift+I" = "workspace-move-up";
        "Mod+Shift+U" = "workspace-move-down";
        "Mod+Shift+Page_Up" = "workspace-move-up";
        "Mod+Shift+Page_Down" = "workspace-move-down";

        "Mod+Shift+Alt+Left" = "workspace-move-to-output-left";
        "Mod+Shift+Alt+H" = "workspace-move-to-output-left";
        "Mod+Shift+Alt+A" = "workspace-move-to-output-left";
        "Mod+Shift+Alt+Right" = "workspace-move-to-output-right";
        "Mod+Shift+Alt+L" = "workspace-move-to-output-right";
        "Mod+Shift+Alt+D" = "workspace-move-to-output-right";
        "Mod+Shift+Alt+Down" = "workspace-move-to-output-down";
        "Mod+Shift+Alt+J" = "workspace-move-to-output-down";
        "Mod+Shift+Alt+S" = "workspace-move-to-output-down";
        "Mod+Shift+Alt+Up" = "workspace-move-to-output-up";
        "Mod+Shift+Alt+K" = "workspace-move-to-output-up";
        "Mod+Shift+Alt+W" = "workspace-move-to-output-up";

        "Mod+Left" = "window-focus-left";
        "Mod+H" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+L" = "window-focus-right";
        "Mod+Up" = "window-focus-up";
        "Mod+K" = "window-focus-up";
        "Mod+Down" = "window-focus-down";
        "Mod+J" = "window-focus-down";
        "Mod+MouseBack" = "window-focus-down";
        "Mod+MouseForward" = "window-focus-up";
        "Mod+WheelUp" = "window-focus-left";
        "Mod+WheelDown" = "window-focus-right";

        "Mod+Home" = "column-focus-first";
        "Mod+End" = "column-focus-last";

        "Mod+N" = "window-focus-switch-floating";
        "Mod+Alt+N" = "window-focus-switch-floating";
        "Mod+Shift+V" = "window-focus-switch-floating";
        "Alt+grave" = "window-focus-switch-floating";

        "Mod+Shift+Left" = "output-focus-left";
        "Mod+Shift+H" = "output-focus-left";
        "Mod+Shift+Right" = "output-focus-right";
        "Mod+Shift+L" = "output-focus-right";
        "Mod+Shift+Up" = "output-focus-up";
        "Mod+Shift+K" = "output-focus-up";
        "Mod+Shift+Down" = "output-focus-down";
        "Mod+Shift+J" = "output-focus-down";

        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };
        "Alt+F4" = {
          action = "window-close";
          repeat = false;
        };
        "Mod+MouseMiddle" = "window-close";

        "Mod+V" = "window-toggle-floating";
        "Mod+F" = "window-toggle-maximize";
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-secondary-extent";
        "Mod+Equal" = "window-modify-primary-extent 0.05";
        "Mod+Minus" = "window-modify-primary-extent -0.05";
        "Mod+Shift+Equal" = "window-modify-secondary-extent 0.05";
        "Mod+Shift+Minus" = "window-modify-secondary-extent -0.05";
        "Mod+Ctrl+F" = "window-set-primary-extent 1.0";

        "Mod+C" = "column-center";

        "Mod+Ctrl+Home" = "column-move-to-first";
        "Mod+Ctrl+End" = "column-move-to-last";
        "Mod+Ctrl+A" = "column-move-left";
        "Mod+Ctrl+H" = "column-move-left";
        "Mod+Ctrl+Left" = "column-move-left";
        "Mod+Ctrl+D" = "column-move-right";
        "Mod+Ctrl+L" = "column-move-right";
        "Mod+Ctrl+Right" = "column-move-right";
        "Mod+Ctrl+WheelUp" = "column-move-left";
        "Mod+Ctrl+WheelDown" = "column-move-right";

        "Mod+Ctrl+J" = "window-move-down";
        "Mod+Ctrl+K" = "window-move-up";
        "Mod+S" = "window-move-down";
        "Mod+W" = "window-move-up";

        "Mod+A" = "window-consume-or-expel-left";
        "Mod+D" = "window-consume-or-expel-right";
        "Mod+BracketLeft" = "window-consume-or-expel-left";
        "Mod+BracketRight" = "window-consume-or-expel-right";
        "Mod+Period" = "window-consume-or-expel-right";
        "Mod+Shift+D" = "window-consume-or-expel-right";
        "Mod+Comma" = "window-consume-from-right";
        "Mod+Shift+A" = "window-consume-from-right";

        "Mod+Shift+X" = "column-toggle-tabbed";

        "Mod+Alt+F" = "window-toggle-fullscreen";

        "Mod+Shift+Ctrl+Left" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+H" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+A" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+Right" = "column-move-to-output-right";
        "Mod+Shift+Ctrl+L" = "column-move-to-output-right";
        "Mod+Shift+Ctrl+D" = "column-move-to-output-right";
        "Mod+Shift+Ctrl+Down" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+J" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+S" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+Up" = "column-move-to-output-up";
        "Mod+Shift+Ctrl+K" = "column-move-to-output-up";
        "Mod+Shift+Ctrl+W" = "column-move-to-output-up";

        "Mod+M" = "window-move-to-scratchpad";
        "Mod+Alt+X" = "window-toggle-scratchpad";
        "Mod+Alt+Z" = "scratchpad-toggle";

        "Mod+O" = {
          action = "overview-toggle";
          repeat = false;
        };
        "Mod+G" = {
          action = "overview-toggle";
          repeat = false;
        };

        "Alt+Tab" = {
          action = "spawn dms ipc call window-switcher hold";
          repeat = false;
        };
        "Mod+Tab" = {
          action = "spawn dms ipc call window-switcher hold";
          repeat = false;
        };
        "Print" = "spawn dms screenshot && pkill -f -USR1 screenshot-sound.sh";
        "XF86Launch1" = "spawn dms screenshot && pkill -f -USR1 screenshot-sound.sh";
        "Mod+Alt+A" = "spawn dms screenshot && pkill -f -USR1 screenshot-sound.sh";
        "Ctrl+Print" = "spawn dms screenshot && pkill -f -USR1 screenshot-sound.sh";
        "Alt+XF86Launch1" = "spawn dms screenshot && pkill -f -USR1 screenshot-sound.sh";
        "Mod+Alt+Ctrl+A" = "spawn dms screenshot annotate && pkill -f -USR1 screenshot-sound.sh";
        "Shift+Print" = "spawn dms screenshot full && pkill -f -USR1 screenshot-sound.sh";
        "Mod+Alt+Ctrl+Shift+A" = "spawn dms screenshot full && pkill -f -USR1 screenshot-sound.sh";
        "Ctrl+XF86Launch1" = "spawn dms screenshot full && pkill -f -USR1 screenshot-sound.sh";

        "Mod+P" = {
          action = ''spawn ${pkgs.wl-mirror}/bin/wl-mirror "$(umbriel outputs --json | ${pkgs.jq}/bin/jq -r '.[] | select(.focused) | .name')"'';
          repeat = false;
        };
      };
      window_rule = [
        {
          match.app_id = [
            "^gnome-control-center$"
            "^pavucontrol$"
            "^nm-connection-editor$"
          ];
          default_floating = false;
          default_scrolling_extent = 0.5;
        }
        {
          match.app_id = [
            "^gnome-calculator$"
            "^galculator$"
            "^blueman-manager$"
            "^xdg-desktop-portal$"
          ];
          default_floating = true;
        }
        {
          match.app_id = "^zoom$";
          default_floating = true;
        }
        {
          match.app_id = "^imv$";
          default_floating = true;
          default_focused = true;
        }
        {
          match.app_id = [
            "^com.gabm.satty$"
            "^media_info$"
            "^video2gif$"
            "^floating-term$"
            "^nm-connection-editor$"
            "^niri-quick-switch$"
            "^blueman-manager$"
            "^flameshot$"
            "^com.github.hluk.copyq$"
            "^be.alexandervanhee.gradia$"
            "^waypaper$"
            "^clipse-gui$"
            "^markpix$"
            "^better_control.py$"
            "^org.gnome.FileRoller$"
          ];
          default_floating = true;
        }
        {
          match.app_id = "^steam$";
          match.title = "Friends List";
          default_floating = true;
        }
        {
          match.app_id = "^blueberry.py$";
          match.title = "蓝牙";
          default_floating = true;
        }
        {
          match.app_id = "^org.pulseaudio.pavucontrol$";
          match.title = "音量控制";
          default_floating = true;
        }
        {
          match.app_id = "^org.gnome.clocks$";
          match.title = "时钟";
          default_floating = true;
        }
        {
          match.app_id = "^fcitx$";
          match.title = "Fcitx5 Input Window";
          default_floating = true;
        }
        {
          match.app_id = "^thunar$";
          match.title = "文件操作进度";
          default_floating = true;
        }
        {
          match.title = [
            "群聊的聊天记录"
            "聊天记录"
            "日历"
            "重命名"
            "Steam 设置"
            "另存为"
          ];
          default_floating = true;
        }
        {
          match.app_id = "^quickterminal$";
          default_floating = true;
          default_position = {
            x = 20;
            y = 20;
            anchor = "top";
          };
        }
        {
          match.app_id = [
            "^bluetui$"
            "^impala$"
          ];
          default_floating = true;
          default_floating_size_px = {
            width = 800;
            height = 800;
          };
        }
        {
          match.app_id = "^clipse$";
          default_floating = true;
          default_floating_size_px = {
            width = 625;
            height = 700;
          };
        }
        {
          match.app_id = "^waydroid$";
          default_fullscreen = true;
          default_floating = true;
          border_width = 0;
          shadow = false;
        }
        {
          match.title = "^gsr ui$";
          default_fullscreen = true;
          default_floating = true;
          border_width = 0;
          shadow = false;
        }
        {
          match.title = [
            "图片查看器"
            "画中画"
            "图片和视频"
            "视频播放器"
          ];
          default_floating = true;
          opacity = 1.0;
        }
        {
          match.app_id = [
            "^mpv$"
            "^celluloid$"
          ];
          opacity = 1.0;
        }
        {
          match.app_id = [
            "^microsoft-edge$"
            "^wechat$"
            "^QQ$"
            "^clash-verge$"
            "^com.follow.clash$"
            "^org.opengamingcollective.rog-control-center$"
            "^io.missioncenter.MissionCenter$"
            "^yesplaymusic$"
            "^jetbrains-clion$"
            "^jetbrains-idea$"
            "^jetbrains-rustrover$"
            "^jetbrains-pycharm$"
            "^jetbrains-webstorm$"
            "^jetbrains-rider$"
            "^jetbrains-datagrip$"
            "^texstudio$"
            "^Minecraft\\*"
            "^wpsoffice$"
            "^org.gnome.Evolution$"
            "^Audacity$"
            "^marktext$"
            "^modrinth-app$"
            "^gimp$"
            "^Feishu$"
            "^tabby$"
            "virt-manager-wrapped"
            "^org.gnome.baobab$"
            "^com.obsproject.Studio$"
            "^org.shotcut.Shotcut$"
            "^org.kde.kdenlive$"
            "^spark-store$"
            "^Trilium Notes$"
            "^wemeetapp$"
            "^oss-browser2$"
            "^v2rayN$"
            "^steam$"
            "^org.prismlauncher.PrismLauncher$"
            "^Qoder$"
            "Moonlight"
            "^it.mijorus.gearlever$"
            "^org.telegram.desktop"
            "^lobehub-desktop$"
            "^cursor$"
            "^cc-switch$"
            "^KnowledgeBase$"
            "^trilium$"
            "^com-cburch-logisim-Main$"
            "^com.psyche.kelivo$"
            "^net.lutris.Lutris$"
            "^com.usebottles.bottles$"
            "^com.alibabainc.dingtalk$"
            "^Emacs$"
            "^Reasonix$"
            "^Chatgpt$"
            "^code$"
            "^MusicFree$"
            "^VoiceStudio$"
            "^VirtualBox Manager$"
            "^com.dongpl.linglong-store.v2$"
            "^pymss-studio$"
          ];
          default_maximize = true;
        }
        {
          match.app_id = "^org.localsend.localsend_app$";
          default_floating = true;
          default_floating_size_px = {
            width = 800;
            height = 600;
          };
        }
        {
          match.app_id = "^steam$";
          match.title = "^notificationtoasts_\\d+_desktop$";
          default_floating = true;
          default_maximize = false;
          default_position = {
            x = 10;
            y = 10;
            anchor = "bottom_right";
          };
          default_focused = false;
        }
      ];
    };
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  dconf = {
    enable = true;
  };

  qt = {
    enable = true;
    platformTheme.name = "qtengine";
  };

  home.packages = with pkgs; [
    inputs.wayscrollshot.packages.${pkgs.system}.default
    wl-clipboard
    wl-clipboard-x11
    wl-mirror
  ];

  programs.kitty.extraConfig = lib.mkAfter ''
    include dank-theme.conf
    include dank-tabs.conf
  '';

  xdg.configFile."scripts/executable_screenshot-sound.sh" = {
    executable = true;
    text = ''
      #!${pkgs.runtimeShell}
      #
      # =================Configuration=================
      SOUND="/usr/share/sounds/freedesktop/stereo/camera-shutter.oga"
      # This is a "trigger" file, stored in memory (/dev/shm), so read/write is extremely fast
      TRIGGER_FILE="/dev/shm/niri_screenshot_armed"
      # Validity period: after pressing the screenshot key, within how many seconds
      # must an image appear for the sound to play?
      # (Prevents false sounds when you copy an image later after cancelling a screenshot)
      TIMEOUT_SEC=15
      # ===============================================

      if ! command -v pw-play >/dev/null; then
          ${pkgs.libnotify}/bin/notify-send "Error: pw-play not found"
          exit 1
      fi

      arm_trigger() {
          touch "$TRIGGER_FILE"
      }

      trap arm_trigger SIGUSR1

      wl-paste --watch ${pkgs.runtimeShell} -c "
          if wl-paste --list-types 2>/dev/null | grep -q 'image/'; then

              if [ -f \"$TRIGGER_FILE\" ]; then

                  NOW=\$(date +%s)
                  FILE_TIME=\$(stat -c %Y \"$TRIGGER_FILE\")
                  DIFF=\$((NOW - FILE_TIME))

                  if [ \$DIFF -lt $TIMEOUT_SEC ]; then
                      pw-play \"$SOUND\" &

                      rm -f \"$TRIGGER_FILE\"
                  fi
              fi
          fi
      " &
      WATCHER_PID=$!

      trap "kill $WATCHER_PID; exit" INT TERM EXIT

      # Write the current PID for debugging (optional)
      # echo $$ > /tmp/niri-sound.pid

      echo "Screenshot sound service started, waiting for SIGUSR1 signal..."

      while true; do
          sleep infinity & wait $!
      done
    '';
  };

  xdg.configFile."scripts/satty_from_clipboard.sh" = {
    executable = true;
    text = ''
      #!${pkgs.runtimeShell}
      file_path=$(wl-paste --type text/uri-list 2>/dev/null | grep '^file://' | sed 's|^file://||' | tr -d '\r\n')

      if [ -n "$file_path" ]; then
          ${pkgs.satty}/bin/satty -f "$file_path"
      else
          wl-paste --type image/png | ${pkgs.satty}/bin/satty -f -
      fi
    '';
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
  };
}
