{ lib, ... }:
{
  imports = [
    ./ncro.nix
    ../../../shared/server
  ];

  boot.isContainer = true;

  networking = {
    hostName = "ncro";
    interfaces.eth0.useDHCP = true;
    firewall.interfaces.tailscale0.allowedTCPPorts = [ 8999 ];
  };

  services.openssh.settings = {
    AllowUsers = lib.mkForce [
      "jonas"
      "root"
    ];
    PermitRootLogin = lib.mkForce "prohibit-password";
  };

  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIINB7Eb83JeX1IR5KrIJ/g/zmmoOOzmBJIuVsEstGYiL root@ncro"
  ];

  system.stateVersion = "26.11";
}
