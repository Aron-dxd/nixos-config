{
  module =
    { inputs, ... }:
    {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops = {
        defaultSopsFile = ../secrets/secrets.yaml;
        defaultSopsFormat = "yaml";
        age = {
          sshKeyPaths = [ "/persist/home/aron/.ssh/sops-nix" ];
          generateKey = false;
        };
      };
    };
}
