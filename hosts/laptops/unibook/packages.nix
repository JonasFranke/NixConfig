{ pkgs, inputs, ... }:
let
  common = import ../../../shared/laptop/common-packages.nix { inherit pkgs inputs; };
in
{
  environment.systemPackages =
    common
    ++ (with pkgs; [
      spotify
      gcc
      localsend
      python3
      fastfetch
      biome
      inputs.nixvim.packages.${pkgs.stdenv.hostPlatform.system}.default
      openconnect
      discord
      unstable.intellij-idea
      unstable.webstorm
      jdk25_headless
      nixpkgs-review
      cbonsai
      sl
      openssl
      nodejs_24
      appimage-run
      acpi
      heroic
      rpi-imager
      teamtype
      skills
      scribus
      opencloud-desktop
      gnumake
      tex-fmt
    ]);
}
