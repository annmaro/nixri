{ pkgs, ... }:

pkgs.writeShellScriptBin "toggle-night-mode" ''
  if ${pkgs.procps}/bin/pkill -x wlsunset; then
    ${pkgs.libnotify}/bin/notify-send -u low -h string:x-canonical-private-synchronous:wlsunset "Night Mode" "OFF (6500K)"
  else
    ${pkgs.wlsunset}/bin/wlsunset -T 3800 -t 3799 &
    ${pkgs.libnotify}/bin/notify-send -u low -h string:x-canonical-private-synchronous:wlsunset "Night Mode" "ON (3800K)"
  fi
''
