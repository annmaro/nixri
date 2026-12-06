{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  mangoPkg = inputs.mango.packages.${pkgs.stdenv.hostPlatform.system}.mango;
  startMangoScript = pkgs.callPackage ../../packages/mango-scripts/start-mango.nix {
    inherit mangoPkg;
  };
  startMangoDesktop = lib.hiPrio (
    pkgs.writeTextDir "share/wayland-sessions/mango.desktop" ''
      [Desktop Entry]
      Encoding=UTF-8
      Name=Mango
      DesktopNames=mango;wlroots
      Comment=mango WM (with DP-1 HDR/Vulkan detection)
      Exec=${startMangoScript}/bin/start-mango
      Icon=mango
      Type=Application
    ''
  );
in
{
  imports = [
    ../_mango/theme.nix
    ../_mango/swaylock
  ];

  config = lib.mkIf (config.systemSettings.desktop == "mango") {
    environment.systemPackages = with pkgs; [
      mangoPkg
      startMangoScript
      startMangoDesktop
      wlr-randr
      cliphist
      satty
      libnotify
      wtype
      wl-clipboard
      pavucontrol
      brightnessctl
      playerctl
      pamixer
      grim
      slurp
      thunar-volman
      gnome-disk-utility
      wlsunset
      pkgs.screen-record
      wf-recorder
    ];

    services.displayManager.defaultSession = "mango";

    programs.mango = {
      enable = true;
      package = mangoPkg;
    };

    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
        xdg-desktop-portal-gnome
      ];
      xdgOpenUsePortal = true;
      wlr.enable = true;
      configPackages = [ mangoPkg ];
      config.mango = {
        default = lib.mkForce [
          "gtk"
          "gnome"
        ];
        "org.freedesktop.impl.portal.Secret" = lib.mkForce [ "gnome-keyring" ];
        "org.freedesktop.impl.portal.ScreenCast" = lib.mkForce [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = lib.mkForce [ "wlr" ];
        "org.freedesktop.impl.portal.Inhibit" = lib.mkForce [ ];
        "org.freedesktop.impl.portal.OpenURI" = lib.mkForce [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = lib.mkForce (
          if config.systemSettings.guiFileManager == "thunar" then
            [ "gtk" ]
          else
            [
              "dfiles"
              "gtk"
            ]
        );
        "org.freedesktop.impl.portal.Print" = lib.mkForce [ "gtk" ];
      };
    };

    home-manager.sharedModules = [
      inputs.mango.hmModules.mango
      (
        { config, pkgs, ... }:
        let
          startMangoScript = pkgs.callPackage ../../packages/mango-scripts/start-mango.nix {
            inherit mangoPkg;
          };
          toggleNightMode = pkgs.callPackage ../../packages/mango-scripts/nightmode.nix { };
          nvimScratchpad = pkgs.callPackage ../../packages/mango-scripts/nvim-scratchpad.nix { };
          autostartScriptText = pkgs.callPackage ../../packages/mango-scripts/autostart.nix { };

          # Import modular Nix attribute sets
          monitorsSettings = import ../../data/mango/monitors.nix { inherit config pkgs lib; };
          generalSettings = import ../../data/mango/settings.nix { inherit config pkgs lib; };
          bindsSettings = import ../../data/mango/binds.nix { inherit config pkgs lib; };
          animSettings = import ../../data/mango/animations.nix { inherit config pkgs lib; };
          rulesSettings = import ../../data/mango/rules.nix { inherit config pkgs lib; };

        in
        {
          home.packages = [
            startMangoScript
            toggleNightMode
            nvimScratchpad
          ];

          wayland.windowManager.mango = {
            enable = true;
            package = mangoPkg;
            autostart_sh = autostartScriptText;
            settings = lib.mkMerge [
              generalSettings
              monitorsSettings
              rulesSettings
              animSettings
              bindsSettings
            ];
          };
        }
      )
    ];
  };
}
