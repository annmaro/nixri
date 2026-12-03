{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

{
  imports = [ inputs.sysc-greet.nixosModules.default ];

  services.sysc-greet = {
    enable = true;
    compositor = config.systemSettings.desktop;
    mangoPackage = lib.mkIf (config.systemSettings.desktop == "mango")
      inputs.mango.packages.${pkgs.stdenv.hostPlatform.system}.mango;
  };
}
