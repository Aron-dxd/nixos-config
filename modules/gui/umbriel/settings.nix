{
  module =
    { ... }:
    {
      hm.programs.umbriel.settings = {
        output = {
          "eDP-1" = {
            workspaces = "dynamic";
          };
        };

        input = {
          middle_click_paste = false;
          # Prevent windows from being dragged using their title bars
          # Tearing and attaching windows still work
          client_window_drag = false;
          # while dragging a window right clicking will toggle floating;
          window_drag_toggle = "floating";

          # default edge scroll behaviour
          # drag_edge_scroll = {
          #   enabled = true;
          #   trigger_zone = 30;
          #   delay_ms = 100;
          #   max_speed = 1500.0;
          # };

          keyboard = {
            layout = "us";
            variant = "altgr-intl";
            repeat_delay = 400; # I don't have enough patience
            repeat_rate = 25;
          };

          touchpad = {
            tap = true;
            tap_and_drag = true;
            drag_lock = "off";
            natural_scroll = true;
            left_handed = false;
            accel_profile = "adaptive";
            disable_while_typing = true;
            scroll_method = "two_finger";
            click_method = "button_areas";
          };

          mouse = {
            natural_scroll = false;
            left_handed = false;
            accel_profile = "flat";
            sensitivity = 0.0;
            scroll_button = "MouseMiddle";
            scroll_button_lock = false;
          };

          tablet = {
            enabled = true;
            map_to_output = "eDP-1";
            map_to_focused_output = false;
            map_to_focused_window = false;
            left_handed = false;
          };

          focus = {
            # Prevent mouse from taking focus when switching windows by
            # configuring mouse to only take focus once a window boundary has crossed.
            follows_mouse = "sloppy"; # "off", "sloppy", or "always"
            hover_raises = true;
            refocus_raises = true;
          };

          cursor = {
            size = 24;
            hardware_cursor = true;
            follows_focus = false;
            warp_on_open = false;
            hide_when_typing = false;
            hide_timeout_ms = 0;
            hide_on_touch = true;
          };
        };

        workspaces = {
          empty_above = true;
          back_and_forth = false;
        };

        # Overview set to defaults
        # overview = {
        #   zoom = 0.5
        #   scroll_factor_horizontal = 1.0
        #   scroll_factor_vertical = 1.0
        #   background_blur = true
        #   workspace_wallpaper = true
        #   shortcuts = true
        #   titles = true
        #   close_buttons = true
        #   shortcut_keys = "1234567890"
        # };

        layout = {
          mode = "scrolling"; # "scrolling", "dwindle", "master", or "stacking"
          gap = 4;
          extent_presets = [
            0.33333
            0.5
            0.66667
            1.0
          ];
          # No windows cause full screen exits
          new_exits_fullscreen = [ ];
          client_maximize = "column";

          # extra space excluding gap. negative values stand for overlap.
          struts = {
            left = 0;
            right = 0;
            top = 0;
            bottom = 0;
          };

          scrolling = {
            default_extent_fraction = 0.5;
            center_underfull_strip = true;
            center_focused = "never";
            center_on_overview_select = false;
            scroll_step = 60;
          };

          dwindle = {
            # prevent split directions from changing
            preserve_split = true;
            new_toward_cursor = false;
          };

          master = {
            position = "left";
            default_width_fraction = 0.5;
            new_on_top = false;
            new_becomes_master = false;
          };

          stacking = {
            # Windows-like drop zones - top zone is maximize by default
            drop_zones = true;
          };

          tabs = {
            default_display = "normal"; # "tabbed" or "normal"
            new_tab_position = "end";
            wrap_focus = true;
            scroll_switches_tabs = true;
            middle_click_closes = false;
          };
        };
      };
    };
}
