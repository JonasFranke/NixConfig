{ pkgs, inputs, ... }:
let
  nixvim = inputs.nixvim.packages.${pkgs.stdenv.hostPlatform.system}.default.extend {
    colorschemes.tokyonight.enable = false;
    colorschemes.nord.enable = true;
  };
  common = import ../../../shared/laptop/common-packages.nix { inherit pkgs inputs; };
in
{
  environment.systemPackages =
    common
    ++ (with pkgs; [
      unstable.spotify
      modrinth-app
      jq
      unstable.ghostty
      android-studio
      android-tools
      webstorm
      intellij-idea
      unstable.discord
      unstable.heroic
      nvtopPackages.nvidia
      python314
      prusa-slicer
      signal-desktop
      nixvim
      rsync
      protontricks
      protonplus
      winetricks
      wine
      rofi-bluetooth
      unstable.esptool
      gimp
      unstable.nixpkgs-review
      unstable.ausweisapp
      losslesscut-bin
      shotcut
      nixfmt
      brscan4
      noriskclient-launcher
      obsidian
      unstable.opencloud-desktop
      bottles
      tor-browser
      inputs.agenix.packages.x86_64-linux.default
      unstable.opencode
    ]);
}
