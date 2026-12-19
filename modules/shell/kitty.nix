{
  module =
    { ... }:
    {
      hm.programs.kitty = {
        enable = true;
	shellIntegration = {
	  enableFishIntegration = true;
	  mode = "no-sudo";
	};
        settings = {
          include = "~/.config/kitty/themes/noctalia.conf";
          font_size = 16;
          enable_audio_bell = false;
          update_check_interval = 0;
          window_padding_width = "0 0 20 0";
          copy_on_select = "clipboard";
          confirm_os_window_close = 0;
          skip_trailing_spaces = "smart";
        };

      };
    };
}
