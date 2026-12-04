{ config, lib, pkgs, self, ... }:

let
  rmpd = pkgs.callPackage "${self}/modules/packages/rmpd.nix" { };
in
{
  home.packages = [ rmpd ];

  xdg.configFile."rmpd/rmpd.toml".text = ''
    [general]
    music_directory = "${config.home.homeDirectory}/Music"
    # state_file omitted so rmpd starts with a clean queue across boots
    log_level = "info"

    [network]
    port = 6600
    mpris = false

    [audio]
    default_output = "pipewire"
    replay_gain = "off"

    [[output]]
    name = "PipeWire Sound Server"
    type = "pipewire"
    resampler_quality = 0
  '';

  systemd.user.services.rmpd = {
    Unit = {
      Description = "rmpd - Rust Music Player Daemon";
      After = [ "network.target" "pipewire.service" "dashq.service" ];
    };

    Service = {
      ExecStart = "${rmpd}/bin/rmpd";
      Restart = "always";
      StateDirectory = "rmpd";
    };

    Install.WantedBy = [ "graphical-session.target" ];
  };

  services.mpdris2 = {
    enable = true;
    settings.Library.music_dir = "${config.home.homeDirectory}/Music";
  };

  systemd.user.services.mpdris2 = {
    Unit.After = [ "dashq.service" "rmpd.service" ];
    Install.WantedBy = lib.mkForce [ "graphical-session.target" ];
  };
}
