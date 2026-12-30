{ config, lib, ... }:
let
  upstreamKeys = [
    "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    "jonasfranke.cachix.org-1:3nZ2r+ZbqkEi1Iu75vv/Kth9v5eTqzvSoqqDUcZ0acA="
    "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
    "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    "nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA="
  ];
  ncroAddress = if config.networking.hostName == "opencloud" then "localhost" else "opencloud";
in
{
  nix.settings = {
    substituters = lib.mkForce [ "http://${ncroAddress}:8999" ];
    trusted-public-keys = upstreamKeys;
  };
}
