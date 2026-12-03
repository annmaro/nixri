{
  config,
  inputs,
  lib,
  ...
}:

{
  imports = [
    inputs.dux-files.homeModules.dux-files
  ];

  config = lib.mkIf (config.homeSettings.guiFileManager == "dux-files") {
    programs.dux-files = {
      enable = true;
      systemd.enable = true;
    };
  };
}
