{ inputs, ... }:

{
  imports = [
    inputs.lidm.nixosModules.lidm
  ];

  services.displayManager.enable = true;

  systemd.services.lidm.enable = true;

  services.lidm.config = {
    colors = {
      # ANSI SGR sequences with 24-bit RGB text colors from Matugen palette
      # Reset bold/italic/underline/blink/strike on default fg
      fg = "22;23;24;25;29;38;2;222;227;229"; # Matugen on_surface (#dee3e5)
      err = "1;38;2;255;180;171"; # Bold Matugen error (#ffb4ab)
      s_wayland = "38;2;131;211;227"; # Matugen primary (#83d3e3)
      s_xorg = "38;2;177;203;209"; # Matugen secondary (#b1cbd1)
      s_shell = "38;2;188;197;235"; # Matugen tertiary (#bcc5eb)
      e_hostname = "1;38;2;131;211;227"; # Bold Matugen primary (#83d3e3)
      e_date = "38;2;191;200;202"; # Matugen on_surface_variant (#bfc8ca)
      e_box = "38;2;137;146;149"; # Matugen outline (#899295)
      e_header = "1;38;2;131;211;227"; # Bold Matugen primary (#83d3e3)
      e_user = "38;2;222;227;229"; # Matugen on_surface (#dee3e5)
      e_passwd = "38;2;177;203;209"; # Matugen secondary (#b1cbd1)
      e_badpasswd = "1;3;38;2;255;180;171"; # Bold italic Matugen error (#ffb4ab)
      e_key = "38;2;131;211;227"; # Matugen primary (#83d3e3)
    };

    behavior = {
      timefmt = "%a %d %b %H:%M";
      source = [
        "/etc/lidm.env"
        "/etc/locale.conf"
      ];
      user_source = ".lidm.env";
    };
  };
}
