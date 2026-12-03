{ ... }:
''
  $primary: {{base16.base0d.default.hex}};
  $secondary: {{base16.base04.default.hex}};
  $accent: {{base16.base0a.default.hex}};
  $warning: {{base16.base09.default.hex}};
  $error: {{base16.base08.default.hex}};
  $success: {{base16.base0b.default.hex}};
  $foreground: {{colors.on_surface.default.hex}};
  $background: {{colors.surface.default.hex}};
  $surface: {{colors.surface_container_low.default.hex}};
  $panel: {{colors.surface_container_high.default.hex}};
  $dark: true;

  /* progress bar gradients */
  $bar-gradient-default: $secondary $primary;
  $bar-gradient-error: $warning $error;

  /* other vars */
  $block-cursor-foreground: {{colors.on_surface.default.hex}};
  $input-selection-background: {{base16.base0c.default.hex}}40;
  $button-color-foreground: {{colors.surface.default.hex}};
''
