{
  config,
  pkgs,
  ...
}:

{
  programs.thunar = {
    enable = config.systemSettings.guiFileManager == "thunar";
    plugins = with pkgs; [
      thunar-archive-plugin
      thunar-volman
      thunar-media-tags-plugin
    ];
  };

  environment.systemPackages = [ pkgs.file-roller ];
}
