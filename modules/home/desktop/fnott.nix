{ pkgs, ... }:

{
  home.packages = [ pkgs.fnott ];

  systemd.user.services.fnott = {
    Unit = {
      Description = "Fnott Wayland notification daemon";
      PartOf = [ "graphical-session.target" ];
      After = [
        "graphical-session.target"
      ];
      ConditionEnvironment = "WAYLAND_DISPLAY";
    };
    Service = {
      Type = "dbus";
      BusName = "org.freedesktop.Notifications";
      ExecStart = "${pkgs.fnott}/bin/fnott";
      Restart = "on-failure";
      RestartSec = 2;
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
