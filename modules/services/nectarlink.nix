{
  module = { inputs, pkgs, ... }: {
    environment.systemPackages = [
      inputs.nectarlink.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    nix.settings = {
      extra-substituters = [ "https://nectarlink.cachix.org" ];
      extra-trusted-public-keys = [
        "nectarlink.cachix.org-1:YG7lG+pV/KJHYYSPo5KInljxLHa335kGinnOLZd1zX4="
      ];
    };
  };
}
