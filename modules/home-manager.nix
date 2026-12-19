{
  module =
    {
      config,
      lib,
      inputs,
      user,
      ...
    }:
    {
      imports = [
        inputs.home-manager.nixosModules.home-manager
        # make hm an alias for home-manager.users.<user>
        (lib.mkAliasOptionModule [ "hm" ] [ "home-manager" "users" user ])
      ];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = { inherit inputs; };
        users.${user} = {
          home.username = user;
          home.homeDirectory = lib.mkForce "/home/${user}";
          home.stateVersion = config.prefs.homeVersion;
        };
      };
    };
}
