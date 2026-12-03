{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    yt-x
    chafa # High-res terminal image thumbnails for yt-x
  ];

  # Declarative configuration file for yt-x
  # Note: yt-x reads $XDG_CONFIG_HOME/yt-x/config as a sourced shell script
  xdg.configFile."yt-x/config".text = ''
    # yt-x general preferences
    CONFIG_PLAYER="mpv"
    CONFIG_LAUNCHER="fzf"
    CONFIG_ENABLE_PREVIEW=true
    CONFIG_ENABLE_PREVIEW_IMAGES=true
    CONFIG_IMAGE_RENDERER="chafa"
    CONFIG_DISOWN_PLAYER=false
  '';

  # Desktop launcher entry (useful for Wayland launchers like Fuzzel or Rofi)
  xdg.desktopEntries.yt-x = {
    name = "yt-x";
    genericName = "Terminal YouTube Client";
    comment = "Browse YouTube via terminal";
    exec = "${config.homeSettings.terminal} -e yt-x";
    terminal = false;
    categories = [ "AudioVideo" "Audio" "Video" "Player" ];
  };
}
