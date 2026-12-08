{ pkgs, ... }: {
  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    ohMyZsh = {
      enable = true;
      plugins = [ "sudo" ];
      theme = "ys";
    };

    shellAliases = {
      ll = "ls -la";
      ".." = "cd ..";
      "..." = "cd ../..";
      rebuild = "sudo nixos-rebuild switch --flake ~/NixConfig#$(hostname)";
      update = "cd ~/NixConfig && git pull && nix flake update && sudo nixos-rebuild switch --flake .#$(hostname)";
    };
  };
  users.defaultUserShell = pkgs.zsh;
}
