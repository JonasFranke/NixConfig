{ config, lib, ... }:
{
  # The ncro LXC does not use this secret and is not an age recipient.
  age.secrets = lib.optionalAttrs (config.networking.hostName != "ncro") {
    github-key.file = ../../secrets/github-key.age;
  };
}
