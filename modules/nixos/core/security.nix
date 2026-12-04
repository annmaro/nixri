{ pkgs, ... }:

{
  security = {
    rtkit.enable = true;
    polkit.enable = true;
    soteria.enable = true;
    pam.services.ly.enableGnomeKeyring = true;
    sudo.extraConfig = "Defaults pwfeedback";

    apparmor = {
      enable = true;
      killUnconfinedConfinables = true;
      packages = [ pkgs.apparmor-profiles ];
    };
  };
}
