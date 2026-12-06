{
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    inputs.sysc-greet.nixosModules.default
  ];

  services.sysc-greet = {
    enable = true;
    compositor = "mango";
    mangoPackage = inputs.mango.packages.${pkgs.stdenv.hostPlatform.system}.mango;
    gslapperPackage = inputs.gslapper.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };

  # Unlock gnome-keyring on greetd login (matches security.pam.services.login)
  security.pam.services.greetd.enableGnomeKeyring = true;
}
