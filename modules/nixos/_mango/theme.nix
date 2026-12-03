{
  pkgs,
  ...
}:

{
  # 1. System-level environment variables
  environment.variables = {
    XCURSOR_THEME = "catppuccin-mocha-mauve-cursors";
    XCURSOR_SIZE = "24";
  };

  # 2. System packages for fonts, cursors, and Qt integration
  environment.systemPackages = with pkgs; [
    catppuccin-cursors.mochaMauve
    papirus-icon-theme
    nerd-fonts.jetbrains-mono
    dejavu_fonts
    adw-gtk3
    libsForQt5.qt5ct
    kdePackages.qt6ct
  ];

  home-manager.sharedModules = [
    (
      { config, ... }:
      {
        # Cursor theme configuration
        home.pointerCursor = {
          enable = true;
          package = pkgs.catppuccin-cursors.mochaMauve;
          name = "catppuccin-mocha-mauve-cursors";
          size = 24;
          gtk.enable = true;
          x11.enable = true;
        };

        # GTK theme configuration
        gtk = {
          enable = true;
          iconTheme = {
            package = pkgs.papirus-icon-theme.override { color = "blue"; };
            name = "Papirus-Dark";
          };
          theme = {
            name = "adw-gtk3";
            package = pkgs.adw-gtk3;
          };
          font = {
            name = "DejaVu Sans";
            size = 11;
          };
        };

        # Dconf / GSettings configuration for GNOME & GTK apps
        dconf.settings = {
          "org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            accent-color = "blue";
            gtk-theme = "adw-gtk3";
            icon-theme = "Papirus-Dark";
            cursor-theme = "catppuccin-mocha-mauve-cursors";
            cursor-size = 24;
            font-name = "DejaVu Sans 11";
          };
        };

        # QT theme configuration using qtct and Fusion style for full palette honoring
        qt = {
          enable = true;
          platformTheme.name = "qtct";
          style.name = "Fusion";
        };

        # qt5ct and qt6ct declarative configuration
        xdg.configFile."qt5ct/qt5ct.conf".text = ''
          [Appearance]
          color_scheme_path=${config.home.homeDirectory}/.config/qt5ct/colors/matugen.conf
          custom_palette=true
          icon_theme=Papirus-Dark
          standard_dialogs=default
          style=Fusion

          [Fonts]
          fixed="JetBrainsMono Nerd Font,11"
          general="DejaVu Sans,11"
        '';

        xdg.configFile."qt6ct/qt6ct.conf".text = ''
          [Appearance]
          color_scheme_path=${config.home.homeDirectory}/.config/qt6ct/colors/matugen.conf
          custom_palette=true
          icon_theme=Papirus-Dark
          standard_dialogs=default
          style=Fusion

          [Fonts]
          fixed="JetBrainsMono Nerd Font,11"
          general="DejaVu Sans,11"
        '';
      }
    )
  ];
}
