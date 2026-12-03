{ pkgs, gslapper, ... }:

pkgs.writeShellApplication {
  name = "mango-wallpaper";

  runtimeInputs = with pkgs; [
    coreutils
    procps
    awww
    gslapper
  ];

  text = ''
    CACHE_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/wallpaper"
    LAST_WALL="$CACHE_DIR/last_wallpaper"
    STATE_WALL="''${XDG_STATE_HOME:-$HOME/.local/state}/matugen/current_wallpaper"
    VIDEO_WALL_CANDIDATES=(
      "$HOME/Pictures/Wallpapers/output.mp4"
      "$HOME/Pictures/Wallpapers/output_1080p.mp4"
    )
    mkdir -p "$CACHE_DIR"

    if [ "$#" -ge 1 ] && [ -n "$1" ] && [ "$1" != "\$wallpaper" ]; then
      TARGET_WALL="$1"
    elif [ -f "$STATE_WALL" ]; then
      TARGET_WALL="$(cat "$STATE_WALL")"
    elif [ -f "$LAST_WALL" ]; then
      TARGET_WALL="$(cat "$LAST_WALL")"
    else
      TARGET_WALL=""
      for candidate in "''${VIDEO_WALL_CANDIDATES[@]}"; do
        if [ -f "$candidate" ]; then
          TARGET_WALL="$candidate"
          break
        fi
      done
      [ -z "$TARGET_WALL" ] && TARGET_WALL="''${VIDEO_WALL_CANDIDATES[0]}"
    fi

    if [ -z "$TARGET_WALL" ]; then
      TARGET_WALL="''${VIDEO_WALL_CANDIDATES[0]}"
    fi

    case "$TARGET_WALL" in
      ~/*) TARGET_WALL="$HOME/''${TARGET_WALL#~/}" ;;
    esac

    case "$TARGET_WALL" in
      *.mp4|*.webm|*.mkv|*.mov)
        if [ ! -f "$TARGET_WALL" ]; then
          echo "Error: video wallpaper '$TARGET_WALL' does not exist." >&2
          exit 1
        fi
        awww kill 2>/dev/null || pkill -x awww-daemon 2>/dev/null || true
        pkill -x gslapper 2>/dev/null || true
        sleep 0.1
        printf '%s\n' "$TARGET_WALL" > "$LAST_WALL"
        nohup gslapper -o "loop" '*' "$TARGET_WALL" >"$CACHE_DIR/gslapper.log" 2>&1 </dev/null &
        ;;
      *)
        if [ ! -f "$TARGET_WALL" ]; then
          echo "Error: wallpaper '$TARGET_WALL' does not exist." >&2
          exit 1
        fi
        pkill -x gslapper 2>/dev/null || true
        if ! awww query >/dev/null 2>&1; then
          awww kill 2>/dev/null || pkill -f '(\.awww-daemon|awww-daemon)' 2>/dev/null || true
          sleep 0.2
          pkill -9 -f '(\.awww-daemon|awww-daemon)' 2>/dev/null || true
          rm -f "''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"/*awww* "''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"/*swww*
          awww-daemon >"$CACHE_DIR/awww-daemon.log" 2>&1 &
          sleep 0.5
        fi
        printf '%s\n' "$TARGET_WALL" > "$LAST_WALL"
        awww img "$TARGET_WALL" \
          --transition-type grow \
          --transition-pos center \
          --transition-duration 1.2 \
          --transition-fps 120
        ;;
    esac
  '';
}
