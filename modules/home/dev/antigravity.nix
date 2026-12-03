{ config, lib, pkgs, ... }:

let
  antigravityBasePackage = pkgs.google-antigravity-no-fhs;
  antigravityIdePackage = pkgs.google-antigravity-ide-no-fhs.overrideAttrs (old: {
    buildInputs = (old.buildInputs or [ ]) ++ [
      pkgs.curl
      pkgs.openssl
      pkgs.webkitgtk_4_1
      pkgs.libsoup_3
    ];
  });
in
{
  config = lib.mkMerge [
    # Keep Antigravity IDE installed as an alternate editor.
    {
      home.packages = [
        antigravityBasePackage
        antigravityIdePackage
      ];

      # Merge workbench.colorTheme into Antigravity's settings.json if not present
      home.activation.antigravitySettings = config.lib.dag.entryAfter [ "writeBoundary" ] ''
        AG_SETTINGS="$HOME/.antigravity-ide/User/settings.json"
        if [ -f "$AG_SETTINGS" ] && [ ! -L "$AG_SETTINGS" ]; then
          ${pkgs.jq}/bin/jq '."workbench.colorTheme" = "Dynamic Base16 DankShell"' "$AG_SETTINGS" > "$AG_SETTINGS.tmp" 2>/dev/null && \
          mv "$AG_SETTINGS.tmp" "$AG_SETTINGS" || true
        elif [ ! -f "$AG_SETTINGS" ]; then
          mkdir -p "$(dirname "$AG_SETTINGS")"
          echo '{"workbench.colorTheme": "Dynamic Base16 DankShell"}' > "$AG_SETTINGS"
        fi
      '';
    }
    (lib.mkIf (config.homeSettings.editor == "antigravity") {
      programs.antigravity = {
        enable = true;
        package = antigravityIdePackage;
      };

      home.file.".local/share/applications/antigravity-ide.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Exec=antigravity-ide %F
        Icon=antigravity-ide
        Name=Antigravity IDE
        Comment=Google Antigravity IDE
        Categories=Development;IDE;
        Terminal=false
        MimeType=text/plain;
      '';
    })
  ];
}
