{
  inputs,
  pkgs,
  ...
}:
let
  # mkLuaInline lets us embed raw Lua expressions inside the settings attrset
  wallpaper = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/dharmx/walls/refs/heads/main/nord/a_video_game_graphics_of_a_forest_and_a_lake.png";
    hash = "sha256-xZR4++PKgvWCAuRKBVu2frSBZdsGfdb+lhYc4or0nQs=";
  };
in
{

  wayland.windowManager.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    systemd.enable = false;

    configType = "lua";

    settings = { }; # For stylix

    extraConfig = builtins.readFile ./hyprland.lua;

  };

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = "";
          path = "${wallpaper}";
        }
      ];
    };
  };

  programs.hyprlock = {
    enable = true;
    settings = {
      "$font" = "Monospace";
      general = {
        hide_cursor = false;
      };

      animations = {
        enabled = true;
        bezier = "linear, 1, 1, 0, 0";
        animation = [
          "fadeIn, 1, 5, linear"
          "fadeOut, 1, 5, linear"
          "inputFieldDots, 1, 2, linear"
        ];
      };

      background = {
        path = "${wallpaper}";
      };

      input-field = {
        size = "20%, 5%";
        outline_thickness = 3;

        placeholder_text = "<i>ENTER PASSWORD...</i>";

        fade_on_empty = false;
        rounding = 15;

        font_family = "$font";
        fail_text = "$PAMFAIL";

        dots_spacing = 0.3;

        position = "0, -20";
        halign = "center";
        valign = "center";
      };

      label = [
        {
          text = "$TIME";
          font_size = 90;
          font_family = "$font";
          position = "-40, 0";
          halign = "right";
          valign = "top";
        }
        {
          text = "cmd[update:60000] date +'%A, %d %B %Y'";
          font_size = 35;
          font_family = "$font";
          position = "-30, -150";
          halign = "right";
          valign = "top";
        }
      ];
    };
  };

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        after_sleep_cmd = "hyprctl dispatch dpms on";
        before_sleep_cmd = "loginctl lock-session";
        ignore_dbus_inhibit = false;
        lock_cmd = "hyprlock";
      };

      listener = [
        {
          timeout = 900;
          on-timeout = "brightnessctl -s set 10%";
          on-resume = "brightnessctl -r";
        }
        {
          timeout = 1000;
          on-timeout = "playerctl --player=firefox status 2>/dev/null | grep -q Playing || hyprlock";
        }
        {
          timeout = 1200;
          on-timeout = ''if [ "$(playerctl --player=firefox status)" = "Paused" ]; then hyprctl dispatch dpms off; fi'';
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };

  # UWSM
  xdg.configFile."uwsm/env".text = ''
    export XCURSOR_SIZE=12
    export NIXOS_OZONE_WL=1
  '';

  xdg.configFile."uwsm/env-hyprland".text = ''
    export HYPRCURSOR_SIZE=12
  '';

}
