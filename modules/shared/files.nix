{ pkgs, config, ... }:

let
  githubPublicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIFxmU1RGoSdcWzNx5+8MuFw0rdjJmXQqqhvacRZhtls";
in {
  ".ssh/id_github.pub" = {
    text = githubPublicKey;
  };
}
