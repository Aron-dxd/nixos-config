{
  module =
    {
      config,
      lib,
      pkgs,
      user,
      ...
    }:
    {
      users = {
        mutableUsers = lib.mkForce false;
        users = {
          ${user} = {
            isNormalUser = true;
            extraGroups = [
              "wheel"
              "networkmanager"
              "docker"
            ];
            shell = pkgs.fish;
            hashedPasswordFile = config.sops.secrets."aron-password".path;
          };

          root.hashedPasswordFile = config.sops.secrets."root-password".path;
        };
      };

      programs.zsh.enable = true;

      sops.secrets = {
        "aron-password".neededForUsers = true;
        "root-password".neededForUsers = true;
      };
    };
}
