{ ... }:

{
  services.displayManager.ly = {
    enable = true;
    settings = {
      # Session & input
      load = true;
      save = true;
      numlock = true;

      # Large ASCII-art block clock & date/time format
      bigclock = "en";
      clock = "%a %d %b %H:%M";

      # Screen alignment
      box_position_h = 0.5;
      box_position_v = 0.5;
      text_in_center = true;
      corner_top_right = "clock numlock,capslock";

      # Colors (32-bit 0xSSRRGGBB color IDs from Matugen-generated palette;
      # set full_color = false to use 8-color terminal IDs 0x0000..0x0008)
      border_fg = "0x0083D3E3"; # Matugen primary (#83d3e3)
      fg = "0x00DEE3E5"; # Matugen on_surface (#dee3e5)
      error_fg = "0x01FFB4AB"; # Bold Matugen error (#ffb4ab)
    };
  };
}
