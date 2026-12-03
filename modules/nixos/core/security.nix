{ pkgs, ... }:

{
  security = {
    rtkit.enable = true;
    polkit.enable = true;
    soteria.enable = true;
    pam.services.greetd.enableGnomeKeyring = true;
    pam.services.swaylock = { };
    sudo.extraConfig = "Defaults pwfeedback";

    apparmor = {
      enable = true;
      killUnconfinedConfinables = true;
      packages = [ pkgs.apparmor-profiles ];
    };
  };
}
