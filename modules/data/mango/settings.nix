{ ... }:

{
  # Environment
  env = [
    "XDG_CURRENT_DESKTOP,mango"
    "XDG_SESSION_DESKTOP,mango"
    "NIXOS_OZONE_WL,1"
    "ELECTRON_OZONE_PLATFORM_HINT,auto"
    "XCURSOR_THEME,catppuccin-mocha-mauve-cursors"
    "XCURSOR_SIZE,24"
  ];

  # Layout & Scroller Configuration
  circle_layout = "scroller,vertical_scroller,tile,deck,monocle";

  scroller_default_proportion = 0.5;
  scroller_default_proportion_single = 1.0;
  scroller_proportion_preset = "0.5,1.0";
  scroller_focus_center = 0;
  scroller_prefer_center = 0; # Priority: scroller_prefer_overspread > scroller_focus_center > scroller_prefer_center
  scroller_prefer_overspread = 1;
  edge_scroller_pointer_focus = 1;
  # Requires cursor to cross the border faster than this velocity value to trigger focus
  edge_scroller_focus_allow_speed = 25.0;
  # In MangoWM's scroller layout, outer left and right screen padding is controlled by scroller_structs (default 20).
  # Set it to match the window gap (5px) so the left and right screen space equals the space between two windows.
  scroller_structs = 5;

  # Workspace / Tag Configuration:
  tag_num = 9;
  tag_carousel = 1;
  view_current_to_back = 1;

  # Default layout for all tags/workspaces is scroller, and keep first 3 workspaces always persistent (no_hide:1)
  tag_rule = [
    "id:*,layout_name:scroller"
    "id:1,no_hide:1"
    "id:2,no_hide:1"
    "id:3,no_hide:1"
  ];

  # Borders & Blur
  border_px = 2;
  border_radius = 8;
  focus_color = "0xd8a657ff";
  border_color = "0x3c3836ff";
  blur = 1;
  blur_layer = 1;
  blur_optimized = 0; # MUST be 0: when 1, Mango only blurs the bottom wallpaper layer and ignores live windows!
  blur_params_radius = 12;
  blur_params_num_passes = 3;
  blur_params_noise = 0.03;
  blur_params_brightness = 0.95;
  blur_params_contrast = 0.90;
  blur_params_saturation = 1.35;

  # Gaps
  # By default in Mango, gap_inner is 10 and gap_outer is 20.
  # Match outer horizontal gap to inner gap (5px) so the left and right screen space
  # equals the space between two windows.
  gap_inner_horizontal = 5;
  gap_inner_vertical = 5;
  gap_outer_horizontal = 5;
  gap_outer_vertical = 5;

  # Dynamically source Matugen colors generated from the wallpaper
  source_optional = "~/.config/mango/colors.conf";

  # Inspection & Overview Parameters
  overview_gap_inner = 8;
  overview_gap_outer = 32;
  overcircle_center_ratio = 0.5;
  title_message_bar_height = 52;
  title_message_bar_gap = 20;
  jump_labels = "HJKLASDFGQWERTYUIOPZXCVBNM";

  # Hot Corner / Hot Area Overview Configuration
  # Enable or disable the hot corner overview (1 = enable, 0 = disable)
  enable_hotarea = 1;
  # Size of the trigger corner in pixels (default: 10)
  hotarea_size = 15;
  # Set which corner triggers the overview:
  # 0 = Top-Left (GNOME standard)
  # 1 = Top-Right
  # 2 = Bottom-Left (MangoWM default)
  # 3 = Bottom-Right
  hotarea_corner = 0;
  # Prevent triggering when an application is in fullscreen (1 = ignore hot area)
  hotarea_disable_on_fullscreen = 1;
}
