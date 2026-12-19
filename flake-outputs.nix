{ self, nixpkgs, ... }@inputs:
let
  system = "x86_64-linux";
  pkgs = nixpkgs.legacyPackages.${system};
  mkSystem = import ./lib/modules.nix { inherit inputs self; };
in
{
  formatter.${system} = pkgs.nixfmt-rs;

  nixosConfigurations = {
    hiroshima = mkSystem {
      hostname = "hiroshima";
      tags = [ "laptop" ];
      user = "aron";
    };
  };
}
