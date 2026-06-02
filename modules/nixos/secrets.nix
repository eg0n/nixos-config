{ config, pkgs, agenix, secrets, ... }:

let user = "egon"; in
{
  age.identityPaths = [
    "/home/${user}/.ssh/id_ed25519"
  ];

  # Your secrets go here
  age.secrets."github" = {
    symlink = false;
    path = "/home/${user}/.ssh/id_github";
    file =  "${secrets}/github.age";
    mode = "600";
    owner = "${user}";
    group = "wheel";
  };

}
