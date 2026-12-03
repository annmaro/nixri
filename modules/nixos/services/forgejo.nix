{
  config,
  inputs,
  pkgs,
  self,
  ...
}:

{
  imports = [
    inputs.agenix.nixosModules.default
  ];

  age.identityPaths = [ "/home/annmaro/.config/agenix/key.txt" ];
  age.secrets.forgejo_admin_password = {
    file = "${self}/secrets/forgejo_admin_password.age";
    owner = "forgejo";
    group = "forgejo";
    mode = "0400";
  };

  services.forgejo = {
    enable = true;

    # SQLite is lightweight and ideal for local caching/tracking
    database.type = "sqlite3";

    settings = {
      server = {
        DOMAIN = "localhost";
        HTTP_ADDR = "127.0.0.1";
        HTTP_PORT = 3000;
        ROOT_URL = "http://localhost:3000/";
        LANDING_PAGE = "explore";
      };

      # Allow frequent mirror sync intervals
      mirror = {
        DEFAULT_INTERVAL = "8h"; # Default sync schedule for new mirrors
        MIN_INTERVAL = "15m"; # Lower threshold allowed in the web UI/API
      };

      "git.timeout" = {
        DEFAULT = 360;
        MIGRATE = 1800; # 30 minutes (default is 600s)
        MIRROR = 1800; # 30 minutes for scheduled syncs
        CLONE = 1800;
        PULL = 1800;
      };

      # Lock down registration if running strictly for personal caching
      service = {
        DISABLE_REGISTRATION = true;
        ALLOW_ONLY_EXTERNAL_REGISTRATION = false;
        SHOW_REGISTRATION_BUTTON = false;
      };

      session = {
        COOKIE_SECURE = false; # Set to true only if behind HTTPS/reverse proxy
      };

      security = {
        INSTALL_LOCK = true; # Skip the initial web-based setup wizard
      };

      webhook = {
        ALLOWED_HOST_LIST = "loopback"; # Allow local webhook listeners (e.g. 127.0.0.1)
      };
    };
  };

  # Automatically create your initial admin user so you don't get locked out
  systemd.services.forgejo-init-admin = {
    description = "Initialize Forgejo admin user";
    after = [ "forgejo.service" ];
    wants = [ "forgejo.service" ];
    wantedBy = [ "multi-user.target" ];
    environment = {
      USER = config.services.forgejo.user;
      HOME = config.services.forgejo.stateDir;
      FORGEJO_WORK_DIR = config.services.forgejo.stateDir;
      FORGEJO_CUSTOM = config.services.forgejo.customDir;
    };
    serviceConfig = {
      Type = "oneshot";
      User = config.services.forgejo.user;
      Group = config.services.forgejo.group;
    };
    script = ''
      ADMIN_PASSWORD="$(${pkgs.coreutils}/bin/tr -d '\n' < ${config.age.secrets.forgejo_admin_password.path})"
      # Exit gracefully if the admin account already exists
      ${config.services.forgejo.package}/bin/forgejo admin user create \
        --admin \
        --username "localadmin" \
        --password "$ADMIN_PASSWORD" \
        --email "admin@localhost" || true
    '';
  };
}
