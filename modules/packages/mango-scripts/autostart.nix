{ pkgs, ... }:

''
  # Locate PAM-unlocked gnome-keyring control socket if not already in environment
  if [ -z "$GNOME_KEYRING_CONTROL" ]; then
    for ctl in /run/user/$(id -u)/keyring*/control; do
      if [ -S "$ctl" ]; then
        export GNOME_KEYRING_CONTROL="$(dirname "$ctl")"
        break
      fi
    done
  fi

  # Initialize secrets component on the PAM daemon if available
  if [ -n "$GNOME_KEYRING_CONTROL" ] && command -v gnome-keyring-daemon >/dev/null 2>&1; then
    eval $(gnome-keyring-daemon --start --components=secrets 2>/dev/null) || true
  fi

  # Initialize dbus and systemd activation environment with compositor & keyring variables
  dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_ID NIXOS_OZONE_WL XCURSOR_THEME XCURSOR_SIZE MANGO_INSTANCE_SIGNATURE GNOME_KEYRING_CONTROL SSH_AUTH_SOCK || true
  systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_ID NIXOS_OZONE_WL XCURSOR_THEME XCURSOR_SIZE MANGO_INSTANCE_SIGNATURE GNOME_KEYRING_CONTROL SSH_AUTH_SOCK || true
  systemctl --user reset-failed || true

  # Restart dashq, Fnott, Foot, and Soteria now that compositor & session variables are registered
  systemctl --user restart dashq.service || true
  systemctl --user restart fnott.service || true
  systemctl --user restart foot.service || true
  systemctl --user restart polkit-soteria.service || true

  # Restore the saved wallpaper once. Theme generation happens when a wallpaper is selected.
  if command -v mango-wallpaper >/dev/null 2>&1; then
    mango-wallpaper || true
  fi

  # Start clipboard manager
  wl-paste --watch cliphist store &

  # Start with a subtle warm tint; Super+F9 toggles it off or into night mode.
  ${pkgs.wlsunset}/bin/wlsunset -T 4001 -t 4000 &
''
