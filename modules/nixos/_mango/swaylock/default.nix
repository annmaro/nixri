{ inputs, pkgs, ... }:

let
  mangoPkg = inputs.mango.packages.${pkgs.stdenv.hostPlatform.system}.mango;
in
{
  home-manager.sharedModules = [
    (
      { ... }:
      {

        # 1. Configure Swaylock / Swaylock-effects
        # Managed via dynamic Matugen template in ~/.config/swaylock/config
        programs.swaylock = {
          enable = true;
          # Force home-manager to use the swaylock-effects package for blur features
          package = pkgs.swaylock-effects;
        };

        # 2. Configure Swayidle (Idling daemon for Mango)
        services.swayidle = {
          enable = true;

          # Updated syntax: events is now an attrset keyed by the event name
          events = {
            before-sleep = "${pkgs.swaylock-effects}/bin/swaylock -f";
          };

          timeouts = [
            # Timeout 1: Lock the screen after 10 minutes of inactivity
            {
              timeout = 600;
              command = "${pkgs.swaylock-effects}/bin/swaylock -f";
            }
            # Turn off the displays via Mango after 15 minutes of inactivity
            {
              timeout = 900;
              command = "${mangoPkg}/bin/mmsg dispatch sleep_monitor,all || ${pkgs.wlr-randr}/bin/wlr-randr --output eDP-1 --off || true";
              # Turn screens back on when activity is detected
              resumeCommand = "${mangoPkg}/bin/mmsg dispatch wakeup_monitor,all || ${pkgs.wlr-randr}/bin/wlr-randr --output eDP-1 --on || true";
            }
          ];
        };

      }
    )
  ];
}
