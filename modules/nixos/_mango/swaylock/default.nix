{ inputs, pkgs, ... }:

let
  mangoPkg = inputs.mango.packages.${pkgs.stdenv.hostPlatform.system}.mango;
  dashqPkg = inputs.dashq.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  home-manager.sharedModules = [
    (
      { ... }:
      {
        # Configure Swayidle (Idling daemon for Mango) using dashq screenlock
        services.swayidle = {
          enable = true;

          # Updated syntax: events is now an attrset keyed by the event name
          events = {
            before-sleep = "${dashqPkg}/bin/dashq lock";
          };

          timeouts = [
            # Timeout 1: Lock the screen after 10 minutes of inactivity
            {
              timeout = 600;
              command = "${dashqPkg}/bin/dashq lock";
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
