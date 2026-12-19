{
  module =
    {
      inputs,
      pkgs,
      user,
      ...
    }:
    {
      imports = [ inputs.noctalia.nixosModules.default ];
      hm.imports = [ inputs.noctalia.homeModules.default ];
      nixpkgs.overlays = [ inputs.nectarlink.overlays.default ];

      programs.noctalia = {
        enable = true;
        recommendedServices.enable = true;
      };

      hm.programs.noctalia = {
        enable = true;
        systemd.enable = true;
        extraPackages = [
          pkgs.gpu-screen-recorder
          pkgs.evtest
        ];
        settings = ./noctalia-config.toml;
      };

      # allow bongo cat widget to read /dev/input/* without using root
      users.users.${user}.extraGroups = [ "input" ];

      persist.home.dirs = [ ".local/state/noctalia" ];
    };
}
