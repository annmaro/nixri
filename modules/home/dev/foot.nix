{ config, lib, ... }:

let
  homeDir = config.home.homeDirectory;
in
{
  config = lib.mkIf (config.homeSettings.terminal == "foot") {
    programs.foot = {
      enable = true;
      server.enable = true;

      settings = {
        main = {
          include = "${homeDir}/.config/foot/colors.ini";
          font = lib.mkForce "JetBrainsMono Nerd Font:size=14";
          pad = "1x1 center";
          resize-delay-ms = 100; # Reduces sixel image glitching during redraws
        };

        scrollback.lines = 10000;

        bell = {
          urgent = "no";
          notify = "no";
        };

        mouse.hide-when-typing = "yes";

        key-bindings = {
          spawn-terminal = "Control+Alt+n";
          clipboard-copy = "Alt+w";
          clipboard-paste = "Control+y";
        };

        # Optimize Sixel rendering for high-density PDF/DJVU pages in Bookokrat.
        tweak = {
          sixel = "yes";
        };
      };
    };
  };
}
