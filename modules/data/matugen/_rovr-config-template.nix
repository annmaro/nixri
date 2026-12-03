{ ... }:
''
  #:schema https://raw.githubusercontent.com/NSPC911/rovr/refs/tags/v0.10.3/src/rovr/assets/schema.json

  [interface]
  tooltips = true
  nerd_font = true
  use_reactive_layout = true
  show_line_numbers = true
  show_hidden_files = true

  [interface.image_viewer]
  protocol = "Auto"
  max_size = [4000, 4000]

  [theme]
  default = "matugen"
  preview = "default"
  transparent = false

  [[icons.folders]]
  pattern = "*"
  icon = "󰉋"
  color = "{{colors.primary.default.hex}}"
''
