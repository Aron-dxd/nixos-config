{ inputs, self }:
{
  hostname,
  tags ? [ ],
  user,
  system ? "x86_64-linux",
}:
let
  lib = inputs.nixpkgs.lib;
  modulesDir = ../modules;

  # helper to find and import all .nix files in a directory
  loadDir =
    dir:
    let
      fileSet = lib.fileset.fileFilter (file: file.hasExt "nix") dir;
    in
    map (path: import path) (lib.fileset.toList fileSet);

  # filter the definitions based on hosts and tags.
  filteredDefs = lib.filter (
    defs:
    let
      # extract hosts and tags from the metadata
      defHosts = defs.hosts or null;
      defTags = defs.tags or null;

      # check if hosts and tags match what is provided, otherwise consider it as global.
      matchesHost = defHosts != null && lib.elem hostname defHosts;
      matchesTags = defTags != null && lib.any (t: lib.elem t tags) defTags;
      isGlobal = defHosts == null && defTags == null;
    in
    matchesHost || matchesTags || isGlobal
  ) (loadDir modulesDir);

  # keep only nixos module definitions
  filteredModules = map (defs: defs.module) filteredDefs;
in
lib.nixosSystem {
  inherit system;
  specialArgs = {
    inherit inputs self user;
  };
  modules = filteredModules;
}
