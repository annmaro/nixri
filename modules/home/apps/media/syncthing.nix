{ config, lib, ... }:

{
  services.syncthing = {
    enable = true;
    settings = {
      folders = {
        "Notes" = {
          path = "${config.home.homeDirectory}/Notes";
        };
        "Music" = {
          path = "${config.home.homeDirectory}/Music";
        };
      };
    };
  };

  systemd.user.services.syncthing = {
    Unit.After = [ "dashq.service" ];
    Install.WantedBy = lib.mkForce [ "graphical-session.target" ];
  };

  systemd.user.services.syncthing-init = {
    Unit.After = [ "dashq.service" ];
    Install.WantedBy = lib.mkForce [ "graphical-session.target" ];
  };
}
