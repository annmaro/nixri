{ config, ... }:

let
  homeDir = config.home.homeDirectory;
in
{
  programs.cava = {
    enable = true;

    settings = {
      general = {
        framerate = 60;
        sensitivity = 100;
        autosens = 1;
      };

      input = {
        method = "pulse";
        source = "auto";
      };

      color = {
        include = "${homeDir}/.config/cava/colors.cava";
      };
    };
  };
}
