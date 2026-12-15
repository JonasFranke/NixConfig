{ lib, pkgs, ... }: {
  programs.opencode = {
    enable = true;
    package = pkgs.unstable.opencode;
    cli.theme.name = "stylix";
    tui = lib.mkForce { };
  };
}
