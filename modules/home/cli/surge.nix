{ inputs, ... }:

{
  imports = [
    inputs.surge.homeModules.default
  ];

  programs.surge = {
    enable = true;
    # Run the background daemon as a systemd user service alongside aria2.
    headless.enable = true;
    settings = {
      general = {
        # Leave empty to use the current working directory for new downloads.
        default_download_dir = "";
      };
    };
  };
}
