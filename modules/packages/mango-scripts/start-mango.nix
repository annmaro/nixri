{ pkgs, mangoPkg, ... }:

pkgs.writeShellScriptBin "start-mango" ''
  set -euo pipefail

  HDR_DISPLAY_CONNECTED=false

  # Check DP-1 connector status in sysfs
  for status_file in /sys/class/drm/card*-DP-1/status; do
    if [ -f "$status_file" ] && [ "$(cat "$status_file" 2>/dev/null)" = "connected" ]; then
      HDR_DISPLAY_CONNECTED=true
      break
    fi
  done

  if [ "$HDR_DISPLAY_CONNECTED" = true ]; then
    echo "[start-mango] DP-1 4K HDR connected. Launching Mango with Vulkan backend..."
    export WLR_RENDERER=vulkan
    exec ${mangoPkg}/bin/mango -c "$HOME/.config/mango/config.conf"
  else
    echo "[start-mango] DP-1 not connected. Launching Mango standard renderer..."
    exec ${mangoPkg}/bin/mango -c "$HOME/.config/mango/config.conf"
  fi
''
