{ ... }:
''
  /* Matugen-generated GTK3/GTK4 palette and Thunar-specific styling. */
  @define-color accent_color {{colors.primary.default.hex}};
  @define-color accent_bg_color {{colors.primary.default.hex}};
  @define-color accent_fg_color {{colors.on_primary.default.hex}};
  @define-color destructive_color {{colors.error.default.hex}};
  @define-color destructive_bg_color {{colors.error.default.hex}};
  @define-color destructive_fg_color {{colors.on_error.default.hex}};
  @define-color success_color {{colors.tertiary.default.hex}};
  @define-color success_bg_color {{colors.tertiary.default.hex}};
  @define-color success_fg_color {{colors.on_tertiary.default.hex}};
  @define-color warning_color {{colors.secondary.default.hex}};
  @define-color warning_bg_color {{colors.secondary.default.hex}};
  @define-color warning_fg_color {{colors.on_secondary.default.hex}};
  @define-color error_color {{colors.error.default.hex}};
  @define-color error_bg_color {{colors.error.default.hex}};
  @define-color error_fg_color {{colors.on_error.default.hex}};

  /* Window & Surface background overrides */
  @define-color window_bg_color {{colors.surface.default.hex}};
  @define-color window_fg_color {{colors.on_surface.default.hex}};
  @define-color view_bg_color {{colors.surface.default.hex}};
  @define-color view_fg_color {{colors.on_surface.default.hex}};
  @define-color headerbar_bg_color {{colors.surface_container_low.default.hex}};
  @define-color headerbar_fg_color {{colors.on_surface.default.hex}};
  @define-color sidebar_bg_color {{colors.surface_container_low.default.hex}};
  @define-color sidebar_fg_color {{colors.on_surface.default.hex}};
  @define-color card_bg_color {{colors.surface_container.default.hex}};
  @define-color card_fg_color {{colors.on_surface.default.hex}};
  @define-color dialog_bg_color {{colors.surface_container.default.hex}};
  @define-color dialog_fg_color {{colors.on_surface.default.hex}};
  @define-color popover_bg_color {{colors.surface_container.default.hex}};
  @define-color popover_fg_color {{colors.on_surface.default.hex}};

  /* Adwaita color overrides (removes hardcoded blue accents) */
  @define-color blue_1 {{colors.primary.default.hex}};
  @define-color blue_2 {{colors.primary.default.hex}};
  @define-color blue_3 {{colors.primary.default.hex}};
  @define-color blue_4 {{colors.primary.default.hex}};
  @define-color blue_5 {{colors.primary.default.hex}};
  @define-color theme_selected_bg_color {{colors.primary.default.hex}};
  @define-color theme_selected_fg_color {{colors.on_primary.default.hex}};
  @define-color selected_bg_color {{colors.primary.default.hex}};
  @define-color selected_fg_color {{colors.on_primary.default.hex}};

  window.csd > decoration {
    border: 1px solid {{colors.outline.default.hex}};
    outline: none;
    box-shadow: none;
  }
  decoration {
    border: 1px solid {{colors.outline.default.hex}};
    outline: none;
    box-shadow: none;
  }

  /* Thunar & GTK sidebar active / selected item */
  .sidebar treeview:selected,
  .sidebar treeview:selected:focus,
  .sidebar .view:selected,
  .sidebar .view:selected:focus,
  placessidebar row:selected,
  placessidebar row:selected:hover,
  placessidebar row:selected:focus,
  treeview.view:selected,
  treeview.view:selected:focus,
  iconview:selected,
  list:selected,
  row:selected {
    background-color: {{colors.primary.default.hex}};
    color: {{colors.on_primary.default.hex}};
  }

  /* Thunar & GTK notebook tab highlight */
  notebook > header > tabs > tab:checked,
  notebook tab:checked,
  tab:checked,
  tab.active {
    border-bottom: 2px solid {{colors.primary.default.hex}};
    color: {{colors.primary.default.hex}};
  }

  notebook > header > tabs > tab:checked label,
  notebook tab:checked label,
  tab:checked label,
  tab.active label {
    color: {{colors.primary.default.hex}};
  }

  /* Override Thunar Menu Popups for readability */
  window.thunar menu, window.thunar .menu, window.thunar popover {
    background-color: {{colors.surface_container.default.hex}};
    color: {{colors.on_surface.default.hex}};
    border: 1px solid {{colors.outline.default.hex}};
  }
  window.thunar menuitem:hover, window.thunar .menuitem:hover {
    background-color: {{colors.primary.default.hex}};
    color: {{colors.on_primary.default.hex}};
  }

  /* Increase Thunar menubar and sidebar (Places/Devices/Network) sizing */
  window.thunar menubar,
  window.thunar menubar > menuitem {
    font-size: 13pt;
  }
  window.thunar menubar > menuitem {
    padding: 6px 10px;
  }

  window.thunar .shortcuts-pane,
  window.thunar .shortcuts-pane treeview,
  window.thunar .sidebar treeview {
    font-size: 13pt;
  }
  window.thunar .shortcuts-pane treeview.view,
  window.thunar .sidebar treeview.view {
    padding: 4px 6px;
  }
''
