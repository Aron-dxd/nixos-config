{
  module =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
      	bat
	fzf
      ];

      programs.fish.enable = true;
      hm.programs.fish = {
        enable = true;
        preferAbbrs = true;
        shellAbbrs = {
          cp = "cp -ri";
          mv = "mv -i";
          man = "batman";
          mkdir = "mkdir -p";
          mount = "mount --mkdir";
          sl = "ls";
        };
        plugins = [
          {
            name = "bass"; # bash utils in fish
            src = pkgs.fishPlugins.bass.src;
          }
          {
            name = "fzf"; # fuzzy finder
            src = pkgs.fishPlugins.fzf.src;
          }
          {
            name = "tide"; # starship style prompt
            src = pkgs.fishPlugins.tide.src;
          }
          {
            name = "sponge"; # clean up history
            src = pkgs.fishPlugins.sponge.src;
          }
        ];
	
	shellInit = ''
	  set -g tide_prompt_transient_enabled true
	'';
        interactiveShellInit = ''
                	set fish_greeting

          	# sponge config
          	set --global sponge_regex_patterns 'password|passwd'

          	# tide config

          	# Bash-style !! expansion
          	function last_hist_item
          	  echo $history[1]
          	end
          	abbr --add !! --position anywhere --function last_hist_item

		# Explicitly add sudo completion as run0 would override it otherwise
		complete -c sudo -f -a '(__fish_complete_subcommand)'
        '';
      };

      hm.programs.zoxide = {
        enable = true;
        enableFishIntegration = true;
      };

      persist.home.dirs = [
        ".local/share/fish"
	".local/share/zoxide"
      ];
    };
}
