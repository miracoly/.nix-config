{
  lib,
  pkgs,
  ...
}: let
  set-dpi = pkgs.callPackage ../../../derivations/set-dpi.nix {};
  lock-screen = pkgs.callPackage ../../../derivations/lock-screen.nix {};

  everforest = import ../everforest-palette.nix;

  # i3bar button color class where border and background share one color.
  buttonColor = color: text: {
    border = color;
    background = color;
    inherit text;
  };

  # i3 client color class where border, background and child border share one color.
  windowColor = {
    color,
    text,
    indicator ? color,
  }: {
    border = color;
    background = color;
    childBorder = color;
    inherit text indicator;
  };
in {
  xsession.windowManager.i3 = {
    enable = true;
    config = let
      keybindings = {
        mod = "Mod4";
        up = "k";
        down = "j";
        left = "h";
        right = "l";
      };
    in {
      bars = [
        {
          colors = with everforest; {
            # "aa" alpha keeps the bar translucent (i3bar runs with --transparency).
            background = "${bg0}aa";
            statusline = fg;
            separator = grey1;
            focusedWorkspace = buttonColor green bg0;
            activeWorkspace = buttonColor bg2 fg;
            inactiveWorkspace = buttonColor bg1 grey2;
            urgentWorkspace = buttonColor red bg0;
            bindingMode = buttonColor orange bg0;
          };
          extraConfig = ''
            separator_symbol " | "
            i3bar_command i3bar --transparency
          '';
          fonts = {
            names = ["JetBrainsMonoNLNerdFont"];
            size = 10.0;
          };
          statusCommand = "i3status-kbd";
          trayOutput = "primary";
        }
      ];
      colors = with everforest; {
        background = bg0;
        focused = windowColor {
          color = green;
          text = bg0;
          indicator = aqua;
        };
        focusedInactive = windowColor {
          color = bg2;
          text = fg;
        };
        unfocused = windowColor {
          color = bg1;
          text = grey2;
        };
        urgent = windowColor {
          color = red;
          text = bg0;
        };
        placeholder = windowColor {
          color = bg0;
          text = fg;
        };
      };
      floating.border = 0;
      fonts = {
        names = ["JetBrainsMonoNLNerdFont"];
        size = 10.0;
      };
      gaps.inner = 10;

      keybindings = with keybindings;
        lib.mkOptionDefault {
          "floating_modifier" = mod;
          "tiling_drag modifier" = "titlebar";

          # change focus
          "${mod}+${up}" = "focus up";
          "${mod}+${down}" = "focus down";
          "${mod}+${left}" = "focus left";
          "${mod}+${right}" = "focus right";

          # move focused window
          "${mod}+Shift+${up}" = "move up";
          "${mod}+Shift+${down}" = "move down";
          "${mod}+Shift+${left}" = "move left";
          "${mod}+Shift+${right}" = "move right";

          # split
          "${mod}+v" = "split h";
          "${mod}+Shift+v" = "split v";

          # tiling / floating
          "${mod}+Shift+t" = "floating toggle";
          "${mod}+t" = "focus mode_toggle";

          # Applications
          "${mod}+Shift+d" = "exec rofi -show run -modi run";
          "${mod}+c" = "exec rofi -show calc -modi calc -no-show-match -no-sort";
          "${mod}+Shift+b" = "exec --no-startup-id rofi-bluetooth";
          "${mod}+Shift+m" = "exec rofi -show emoji -modi 'emoji:rofimoji --action=copy'";
          "${mod}+Shift+f" = "exec rofi -show filebrowser -modi filebrowser";
          "${mod}+Shift+s" = "exec --no-startup-id rofi-systemd";
          "${mod}+Shift+mod1+p" = "exec rofi -show p -modi p:'rofi-power-menu'";
          "${mod}+Shift+mod1+l" = "exec --no-startup-id ${lock-screen}/bin/lock-screen";
          "${mod}+Shift+mod1+h" = "exec --no-startup-id ${set-dpi}/bin/set-dpi 152";
          "${mod}+Shift+mod1+m" = "exec --no-startup-id ${set-dpi}/bin/set-dpi 200";
          "Print" = "exec flameshot gui";

          # Volume
          "XF86AudioRaiseVolume" = "exec --no-startup-id pactl set-sink-volume @DEFAULT_SINK@ +5% && $refresh_i3status";
          "XF86AudioLowerVolume" = "exec --no-startup-id pactl set-sink-volume @DEFAULT_SINK@ -5% && $refresh_i3status";
          "XF86AudioMute" = "exec --no-startup-id pactl set-sink-mute @DEFAULT_SINK@ toggle && $refresh_i3status";
          "XF86AudioMicMute" = "exec --no-startup-id pactl set-source-mute @DEFAULT_SOURCE@ toggle && $refresh_i3status";

          # Brightness
          "XF86MonBrightnessDown" = "exec --no-startup-id brightnessctl --min-val=1 -q set 5%-";
          "XF86MonBrightnessUp" = "exec --no-startup-id brightnessctl -q set 5%+";
        };

      menu = "rofi -show drun";

      modes = with keybindings;
        lib.mkOptionDefault {
          resize = {
            "${up}" = "resize shrink height 100 px or 10 ppt";
            "${down}" = "resize grow height 100 px or 10 ppt";
            "${left}" = "resize shrink width 100 px or 10 ppt";
            "${right}" = "resize grow width 100 px or 10 ppt";
            "${mod}+r" = "mode default";
          };
        };

      modifier = keybindings.mod;

      startup = [
        {
          command = "blueman-applet";
          notification = false;
        }
        {
          command = "copyq";
          always = true;
          notification = false;
        }
        # TODO - image does not exist in setup
        {
          command = "feh --bg-tile ~/Pictures/wallpaper/8k/everforest_v2.jpg &";
          always = true;
          notification = false;
        }
        {
          command = "flameshot";
          notification = false;
        }
        {
          command = "pa-applet";
          notification = false;
        }
        {
          command = "picom -b";
          always = true;
          notification = false;
        }
        {
          command = "setxkbmap -layout 'de,de' -variant 'us,qwerty' -option 'grp:win_space_toggle'";
          notification = false;
        }
        # { command = "echo 'Xft.dpi: 152' | ${pkgs.xrdb}/bin/xrdb -merge"; always = true; notification = false; }
      ];
      terminal = "kitty";
      window = {
        border = 0;
        hideEdgeBorders = "both";
        titlebar = false;
      };
    };
  };
}
