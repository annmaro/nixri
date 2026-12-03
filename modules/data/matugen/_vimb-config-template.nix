{ ... }:
''
  # Dynamic Matugen UI styling for Vimb
  set status-css=color: {{colors.on_surface.default.hex}}; background-color: {{colors.surface.default.hex}}; font: 12pt monospace;
  set status-ssl-css=color: {{colors.primary.default.hex}}; background-color: {{colors.surface.default.hex}}; font: 12pt monospace;
  set status-ssl-invalid-css=color: {{colors.error.default.hex}}; background-color: {{colors.surface.default.hex}}; font: 12pt monospace;
  set input-css=color: {{colors.on_surface.default.hex}}; background-color: {{colors.surface_container_low.default.hex}}; font: 12pt monospace;
  set input-error-css=color: {{colors.error.default.hex}}; background-color: {{colors.surface_container_low.default.hex}}; font: 12pt monospace;
  set completion-css=color: {{colors.on_surface.default.hex}}; background-color: {{colors.surface.default.hex}}; font: 12pt monospace;
  set completion-hover-css=color: {{colors.primary.default.hex}}; background-color: {{colors.surface_container_high.default.hex}}; font: 12pt monospace;
  set completion-selected-css=color: {{colors.primary.default.hex}}; background-color: {{colors.surface_container_highest.default.hex}}; font: 12pt monospace;
''
