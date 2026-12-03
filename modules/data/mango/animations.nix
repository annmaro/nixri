{ ... }:

{
  animations = 1;
  layer_animations = 1;

  # Tag switch animation: 0 = vertical (niri style), 1 = horizontal
  tag_animation_direction = 0;

  # Animation types: slide, zoom, fade, none
  animation_type = {
    open = "zoom";
    close = "slide";
  };

  layer_animation_type = {
    open = "zoom";
    close = "zoom";
  };

  # Durations (ms)
  animation_duration = {
    move = 300;
    open = 250;
    close = 250;
    tag = 250;
  };

  # Bezier curves (ease_out_cubic: 0.215, 0.61, 0.355, 1)
  animation_curve = {
    open = "0.215,0.61,0.355,1";
    close = "0.215,0.61,0.355,1";
    move = "0.215,0.61,0.355,1";
    tag = "0.215,0.61,0.355,1";
  };
}
