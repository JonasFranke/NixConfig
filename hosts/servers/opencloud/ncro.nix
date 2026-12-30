{ inputs, ... }:
{
  imports = [ inputs.ncro.nixosModules.default ];

  services.ncro = {
    enable = true;
    addUpstreamPublicKeys = false;
    port = 8999;
    settings = {
      server.listen = "0.0.0.0:8999";
      upstreams = [
        {
          url = "https://cache.nixos.org";
          priority = 10;
          public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        }
        {
          url = "https://jonasfranke.cachix.org";
          priority = 5;
          public_key = "jonasfranke.cachix.org-1:3nZ2r+ZbqkEi1Iu75vv/Kth9v5eTqzvSoqqDUcZ0acA=";
        }
        {
          url = "https://hyprland.cachix.org";
          priority = 8;
          public_key = "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=";
        }
        {
          url = "https://nix-community.cachix.org";
          priority = 5;
          public_key = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
        }
        {
          url = "https://nixpkgs-wayland.cachix.org";
          priority = 5;
          public_key = "nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA=";
        }
      ];
    };
  };

  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 8999 ];
}
