{ ... }:
''
  # Global / Default Notification Settings
  min-width=320
  max-width=420
  max-height=0
  stacking-order=bottom-up
  anchor=top-right
  edge-margin-vertical=12
  edge-margin-horizontal=12
  notification-margin=8
  icon-theme=Papirus-Dark
  max-icon-size=48
  selection-helper=fuzzel --dmenu0
  selection-helper-uses-null-separator=yes

  # Default Appearance & Typography
  layer=top
  background={{colors.surface_container.default.hex_stripped}}e6
  border-color={{colors.primary.default.hex_stripped}}ff
  border-radius=14
  border-size=2
  padding-vertical=14
  padding-horizontal=16
  dpi-aware=no

  title-font=DejaVu Sans:size=9:slant=italic
  title-color={{colors.primary.default.hex_stripped}}ff
  title-format=<i>%a%A</i>

  summary-font=DejaVu Sans:size=11:weight=bold
  summary-color={{colors.on_surface.default.hex_stripped}}ff
  summary-format=<b>%s</b>\n

  body-font=DejaVu Sans:size=10
  body-color={{colors.on_surface_variant.default.hex_stripped}}ff
  body-format=%b

  progress-bar-height=6
  progress-color={{colors.primary.default.hex_stripped}}ff
  progress-style=bar

  max-timeout=15
  default-timeout=6

  [low]
  background={{colors.surface.default.hex_stripped}}d9
  border-color={{colors.outline_variant.default.hex_stripped}}ff
  title-color={{colors.outline.default.hex_stripped}}ff
  summary-color={{colors.on_surface_variant.default.hex_stripped}}ff
  body-color={{colors.on_surface_variant.default.hex_stripped}}ff
  max-timeout=10
  default-timeout=4

  [normal]

  [critical]
  layer=overlay
  background={{colors.error_container.default.hex_stripped}}f2
  border-color={{colors.error.default.hex_stripped}}ff
  title-color={{colors.error.default.hex_stripped}}ff
  summary-color={{colors.on_error_container.default.hex_stripped}}ff
  body-color={{colors.on_error_container.default.hex_stripped}}ff
  progress-color={{colors.error.default.hex_stripped}}ff
  max-timeout=0
  default-timeout=0
''
