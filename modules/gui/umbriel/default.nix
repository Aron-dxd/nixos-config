{
  module =
    { inputs, ... }:
    {
      imports = [ inputs.umbriel.nixosModules.default ];
      hm.imports = [ inputs.umbriel.homeModules.default ];

      programs.umbriel.enable = true;
      hm.programs.umbriel = {
        enable = true;
        settings = { 
	  include.optional = {
	    files = [ "~/.config/umbriel/noctalia.toml" ];
	  };
	  general = {
            autostart = [ "keepassxc" ];
	    mod_key = "Super";
	    show_cheatsheet = false;
          };
	};
      };
    };
}
