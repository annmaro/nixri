{
  config,
  inputs,
  pkgs,
  self,
  ...
}:

let
  gslapperPkg = inputs.gslapper.packages.${pkgs.stdenv.hostPlatform.system}.gslapper;

  wallpaper = pkgs.callPackage "${self}/modules/packages/mango-scripts/wallpaper.nix" {
    gslapper = gslapperPkg;
  };

  set-theme = pkgs.writeShellScriptBin "set-theme" ''
    set -euo pipefail

    STATE_DIR="''${XDG_STATE_HOME:-$HOME/.local/state}/matugen"
    MODE_FILE="$STATE_DIR/mode"
    WALL_FILE="$STATE_DIR/current_wallpaper"
    DEFAULT_WALL="$HOME/Pictures/Wallpapers/output.mp4"
    THUMB_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/wallpaper/thumbnails"

    mkdir -p "$STATE_DIR"
    mkdir -p "$THUMB_DIR"
    mkdir -p "$HOME/.config/foot"
    mkdir -p "$HOME/.config/cava"
    mkdir -p "$HOME/.config/nvim/lua"
    mkdir -p "$HOME/.config/zed/themes"

    # 1. Read existing state (defaulting to dark mode)
    CURRENT_MODE="dark"
    if [ -f "$MODE_FILE" ]; then
      CURRENT_MODE="$(cat "$MODE_FILE")"
    fi

    CURRENT_WALL="$DEFAULT_WALL"
    if [ -f "$WALL_FILE" ]; then
      CURRENT_WALL="$(cat "$WALL_FILE")"
    fi

    TARGET_ACTION="''${1:-}"

    # 2. Parse arguments
    case "$TARGET_ACTION" in
      toggle)
        if [ "$CURRENT_MODE" = "dark" ]; then
          TARGET_MODE="light"
        else
          TARGET_MODE="dark"
        fi
        TARGET_WALL="$CURRENT_WALL"
        ;;
      dark|light)
        TARGET_MODE="$TARGET_ACTION"
        TARGET_WALL="''${2:-$CURRENT_WALL}"
        ;;
      ""|current)
        TARGET_MODE="$CURRENT_MODE"
        TARGET_WALL="$CURRENT_WALL"
        ;;
      *)
        if [ -f "$TARGET_ACTION" ]; then
          TARGET_WALL="$(realpath "$TARGET_ACTION")"
          TARGET_MODE="$CURRENT_MODE"
        else
          echo "Error: Unknown argument or file not found: $TARGET_ACTION" >&2
          echo "Usage: set-theme [path/to/image_or_video | toggle | dark | light]" >&2
          exit 1
        fi
        ;;
    esac

    # 3. Persist new state
    echo "$TARGET_MODE" > "$MODE_FILE"
    echo "$TARGET_WALL" > "$WALL_FILE"

    echo "Applying: Mode = $TARGET_MODE | Source = $TARGET_WALL"

    # 4. Apply wallpaper (gSlapper for video, awww for static) and extract Matugen palette
    FEED_WALL=""
    if [ -f "$TARGET_WALL" ]; then
      case "$TARGET_WALL" in
        *.mp4|*.webm|*.mkv|*.mov)
          if command -v mango-wallpaper >/dev/null 2>&1; then
            mango-wallpaper "$TARGET_WALL" || true
          fi
          BASE_NAME="$(basename "$TARGET_WALL")"
          THUMB_PATH="$THUMB_DIR/$BASE_NAME.png"
          if [ ! -f "$THUMB_PATH" ] || [ "$TARGET_WALL" -nt "$THUMB_PATH" ]; then
            ${pkgs.ffmpegthumbnailer}/bin/ffmpegthumbnailer -i "$TARGET_WALL" -o "$THUMB_PATH" -s 256 -q 8 2>/dev/null \
              || ${pkgs.ffmpeg}/bin/ffmpeg -y -ss 00:00:01 -i "$TARGET_WALL" -frames:v 1 "$THUMB_PATH" -v error || true
          fi
          if [ -f "$THUMB_PATH" ]; then
            FEED_WALL="$THUMB_PATH"
          fi
          ;;
        *)
          if command -v mango-wallpaper >/dev/null 2>&1; then
            mango-wallpaper "$TARGET_WALL" || true
          elif command -v awww >/dev/null 2>&1; then
            awww img "$TARGET_WALL" --transition-type wipe || true
          fi
          FEED_WALL="$TARGET_WALL"
          ;;
      esac
    fi

    if [ -n "$FEED_WALL" ] && [ -f "$FEED_WALL" ]; then
      ${pkgs.matugen}/bin/matugen image "$FEED_WALL" -m "$TARGET_MODE" --source-color-index 0 || true
    else
      ${pkgs.matugen}/bin/matugen color hex "#6750A4" -m "$TARGET_MODE" || true
    fi

    # 5. Extract Matugen accent color & apply dynamic GTK/Gnome accent and Papirus folder color
    GTK_CSS="$HOME/.config/gtk-3.0/gtk.css"
    if [ -f "$GTK_CSS" ]; then
      ACCENT_HEX="$(${pkgs.gnused}/bin/sed -n 's/.*accent_color[[:space:]]*\([^;]*\);.*/\1/p' "$GTK_CSS" | tr -d ' ' | head -n 1)"
      if [ -n "$ACCENT_HEX" ]; then
        PAPIRUS_COLOR="$(${pkgs.gawk}/bin/gawk -v hex="$ACCENT_HEX" '
        BEGIN {
          sub(/^#/, "", hex);
          r = strtonum("0x" substr(hex, 1, 2)) / 255.0;
          g = strtonum("0x" substr(hex, 3, 2)) / 255.0;
          b = strtonum("0x" substr(hex, 5, 2)) / 255.0;

          cmax = (r > g) ? ((r > b) ? r : b) : ((g > b) ? g : b);
          cmin = (r < g) ? ((r < b) ? r : b) : ((g < b) ? g : b);
          delta = cmax - cmin;

          if (cmax == 0) sat = 0;
          else sat = delta / cmax;

          if (delta == 0) hue = 0;
          else if (cmax == r) hue = (60 * ((g - b) / delta) + 360) % 360;
          else if (cmax == g) hue = (60 * ((b - r) / delta) + 120) % 360;
          else hue = (60 * ((r - g) / delta) + 240) % 360;

          if (sat < 0.15) {
            print "grey";
            exit;
          }

          if (hue >= 15 && hue < 45) print "orange";
          else if (hue >= 45 && hue < 70) print "yellow";
          else if (hue >= 70 && hue < 165) print "green";
          else if (hue >= 165 && hue < 180) print "teal";
          else if (hue >= 180 && hue < 200) print "cyan";
          else if (hue >= 200 && hue < 255) print "blue";
          else if (hue >= 255 && hue < 290) print "purple";
          else if (hue >= 290 && hue < 345) print "pink";
          else print "red";
        }')"

        GNOME_ACCENT="$PAPIRUS_COLOR"
        [ "$GNOME_ACCENT" = "grey" ] && GNOME_ACCENT="slate"
        [ "$GNOME_ACCENT" = "cyan" ] && GNOME_ACCENT="blue"

        if command -v gsettings >/dev/null 2>&1; then
          XDG_DATA_DIRS="''${XDG_DATA_DIRS:-}:${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" \
          ${pkgs.glib}/bin/gsettings set org.gnome.desktop.interface accent-color "$GNOME_ACCENT" || true
        fi

        # Update Papirus-Dark folder symlinks for Thunar and GTK file managers
        USER_ICON_DIR="''${XDG_DATA_HOME:-$HOME/.local/share}/icons/Papirus-Dark"
        SYSTEM_ICON_DIR="/run/current-system/sw/share/icons/Papirus-Dark"
        mkdir -p "$USER_ICON_DIR"

        if [ ! -f "$USER_ICON_DIR/index.theme" ]; then
          cat > "$USER_ICON_DIR/index.theme" << 'THEME_EOF'
[Icon Theme]
Name=Papirus-Dark
Inherits=Papirus-Dark,Papirus,Adwaita,hicolor
Comment=Papirus-Dark dynamic user folder accent
Directories=22x22/places,24x24/places,32x32/places,48x48/places,64x64/places

[22x22/places]
Size=22
Context=Places
Type=Fixed

[24x24/places]
Size=24
Context=Places
Type=Fixed

[32x32/places]
Size=32
Context=Places
Type=Fixed

[48x48/places]
Size=48
Context=Places
Type=Fixed

[64x64/places]
Size=64
Context=Places
Type=Fixed
THEME_EOF
        fi

        sizes=(22x22 24x24 32x32 48x48 64x64)
        prefixes=("folder-$PAPIRUS_COLOR" "user-$PAPIRUS_COLOR")

        for size in "''${sizes[@]}"; do
          dest_places="$USER_ICON_DIR/$size/places"
          mkdir -p "$dest_places"
          rm -f "$dest_places"/*.svg
          src_places="$SYSTEM_ICON_DIR/$size/places"
          if [ -d "$src_places" ]; then
            for prefix in "''${prefixes[@]}"; do
              for file_path in "$src_places/$prefix"-*.svg "$src_places/$prefix".svg; do
                [ -f "$file_path" ] || continue
                file_name="$(basename "$file_path")"
                base_name="''${file_name/-$PAPIRUS_COLOR/}"
                ln -sf "$file_path" "$dest_places/$base_name"
              done
            done
            # Also mirror generic alias symlinks (e.g. folder-publicshare.svg -> folder-image-people.svg)
            # when their target was just linked into dest_places.
            for file_path in "$src_places"/*.svg; do
              [ -L "$file_path" ] || continue
              file_name="$(basename "$file_path")"
              [ -e "$dest_places/$file_name" ] && continue
              target="$(readlink "$file_path")"
              if [ -e "$dest_places/$target" ]; then
                ln -sf "$target" "$dest_places/$file_name"
              fi
            done
          fi
        done

        if [ -x "${pkgs.gtk3}/bin/gtk-update-icon-cache" ]; then
          ${pkgs.gtk3}/bin/gtk-update-icon-cache -qf "$USER_ICON_DIR" 2>/dev/null || true
        fi
      fi
    fi

    # 6. Notify desktop environment / GTK of color scheme change
    if command -v gsettings >/dev/null 2>&1; then
      XDG_DATA_DIRS="''${XDG_DATA_DIRS:-}:${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" \
      ${pkgs.glib}/bin/gsettings set org.gnome.desktop.interface color-scheme "prefer-$TARGET_MODE" || true
    fi

    # Restart Thunar daemon if running to ensure it picks up the updated GTK styles and icon cache
    if pgrep -x thunar >/dev/null 2>&1; then
      thunar -q 2>/dev/null || true
      sleep 0.2
      thunar --daemon >/dev/null 2>&1 &
    fi

    # Reload foot terminal server so running clients and new windows reload theme colors
    systemctl --user reload foot-server.service 2>/dev/null || true

    # 7. Reload compositor configuration so dynamic borders, window rules, and accents take effect
    if command -v mmsg >/dev/null 2>&1; then
      mmsg dispatch reload_config 2>/dev/null || true
    fi
  '';

  waytrogen-hook = pkgs.writeShellApplication {
    name = "waytrogen-hook";

    runtimeInputs = [ set-theme ];

    text = ''
      # Waytrogen passes: $1 = monitor, $2 = wallpaper path, $3 = state JSON
      WALL_PATH="''${2:-}"
      if [ -n "$WALL_PATH" ] && [ -f "$WALL_PATH" ]; then
        exec set-theme "$WALL_PATH"
      fi
    '';
  };

  waytrogenPkg = pkgs.symlinkJoin {
    name = "waytrogen";
    paths = [ pkgs.waytrogen ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/waytrogen \
        --add-flags "--external-script ${config.home.profileDirectory}/bin/waytrogen-hook"
    '';
  };
in
{
  home.packages = with pkgs; [
    awww
    gslapperPkg
    ffmpegthumbnailer
    matugen
    wallpaper
    set-theme
    waytrogen-hook
    waytrogenPkg
  ];
}
