{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.homeSettings.tuiFileManager == "rovr";
in
lib.mkIf cfg {
  home.packages = [ pkgs.rovr ];


  programs.bash.initExtra = lib.mkIf (config.homeSettings.shell == "bash") ''
    r() {
      local tmp="$(mktemp -t "rovr-cwd.XXXXXX")"
      rovr --cwd-file="$tmp" "$@"
      if [ -f "$tmp" ]; then
        local cwd="$(cat -- "$tmp")"
        rm -f -- "$tmp"
        if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
          cd -- "$cwd"
        fi
      fi
    }
  '';

  programs.zsh.initExtra = lib.mkIf (config.homeSettings.shell == "zsh") ''
    r() {
      local tmp="$(mktemp -t "rovr-cwd.XXXXXX")"
      rovr --cwd-file="$tmp" "$@"
      if [ -f "$tmp" ]; then
        local cwd="$(cat -- "$tmp")"
        rm -f -- "$tmp"
        if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
          cd -- "$cwd"
        fi
      fi
    }
  '';

  programs.fish.functions = lib.mkIf (config.homeSettings.shell == "fish") {
    r = ''
      set -l tmp (mktemp -t "rovr-cwd.XXXXXX")
      rovr --cwd-file="$tmp" $argv
      if test -f "$tmp"
        set -l cwd (cat -- "$tmp")
        rm -f -- "$tmp"
        if test -n "$cwd" -a "$cwd" != "$PWD"
          cd -- "$cwd"
        end
      end
    '';
  };
}
