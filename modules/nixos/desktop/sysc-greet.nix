{
  inputs,
  pkgs,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;
  mangoPkg = inputs.mango.packages.${system}.mango;
  gslapperPkg = inputs.gslapper.packages.${system}.default;

  # Remove unused compositor configs (niri, hyprland, sway, cagebreak) whose
  # substituted store paths would otherwise pull those compositors into the closure.
  syscGreetPkg = inputs.sysc-greet.packages.${system}.default.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      rm -f $out/etc/greetd/niri-greeter-config.kdl \
            $out/etc/greetd/hyprland-greeter-config.lua \
            $out/etc/greetd/sway-greeter-config \
            $out/etc/greetd/cagebreak-greeter-config
    '';
  });
in
{
  users.users.greeter = {
    isSystemUser = true;
    group = "greeter";
    home = "/var/lib/greeter";
    createHome = true;
  };

  users.groups.greeter = { };

  # Expose Wayland sessions for sysc-greet to discover
  environment.pathsToLink = [ "/share/wayland-sessions" ];

  services.greetd = {
    enable = true;
    settings = {
      terminal.vt = 1;
      default_session = {
        command = "${mangoPkg}/bin/mango -c /etc/greetd/mango-greeter-config.conf -s /etc/greetd/mango-greeter-session.sh";
        user = "greeter";
      };
    };
  };

  environment.systemPackages = [
    syscGreetPkg
    pkgs.kitty
    gslapperPkg
    mangoPkg
  ];

  environment.etc = {
    "greetd/kitty.conf".source = "${syscGreetPkg}/etc/greetd/kitty.conf";
    "greetd/mango-greeter-config.conf".source = "${syscGreetPkg}/etc/greetd/mango-greeter-config.conf";
    "greetd/mango-greeter-session.sh" = {
      source = "${syscGreetPkg}/etc/greetd/mango-greeter-session.sh";
      mode = "0755";
    };
    "polkit-1/rules.d/85-greeter.rules".source = "${syscGreetPkg}/etc/polkit-1/rules.d/85-greeter.rules";
  };

  systemd.tmpfiles.rules = [
    "d /var/cache/sysc-greet 0755 greeter greeter -"
    "L+ /usr/share/sysc-greet - - - - ${syscGreetPkg}/share/sysc-greet"
  ];

  security.polkit.enable = true;

  # Unlock gnome-keyring on greetd login (matches security.pam.services.login)
  security.pam.services.greetd.enableGnomeKeyring = true;
}
