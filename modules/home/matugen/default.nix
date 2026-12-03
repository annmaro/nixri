{
  config,
  pkgs,
  lib,
  self,
  ...
}:

let
  tomlFormat = pkgs.formats.toml { };
  homeDir = config.home.homeDirectory;
  rovrInitialMatugenConfig = tomlFormat.generate "matugen-rovr-config" {
    config = { };
    templates.rovr = {
      input_path = "${homeDir}/.config/matugen/templates/rovr.tcss";
      output_path = "${homeDir}/.config/rovr/themes/matugen.tcss";
    };
    templates.rovr_config = {
      input_path = "${homeDir}/.config/matugen/templates/rovr-config.toml";
      output_path = "${homeDir}/.config/rovr/config.toml";
    };
  };
  antigravityColorCustomizations = "${config.xdg.stateHome}/dms-theme/antigravity-color-customizations.json";

  # Clean base neutral palette (initial fallback before dynamic wallpaper extraction)
  basePalette = {
    base00 = "18181b"; # Background
    base01 = "27272a"; # Surface Container Low
    base02 = "3f3f46"; # Selection / Panel
    base03 = "52525b"; # Surface Container High / Muted
    base04 = "a1a1aa"; # Outline / Secondary
    base05 = "e4e4e7"; # Foreground / On Surface
    base06 = "f4f4f5";
    base07 = "fafafa";
    base08 = "ef4444"; # Error / Red
    base09 = "f97316"; # Warning / Orange
    base0A = "eab308"; # Accent / Yellow
    base0B = "22c55e"; # Success / Green
    base0C = "06b6d4"; # Cyan / Aqua
    base0D = "3b82f6"; # Blue / Info
    base0E = "a855f7"; # Purple / Mauve
    base0F = "d97706"; # Amber
  };

  nvimTemplateContent = import "${self}/modules/data/matugen/_nvim-template.nix" { inherit lib; };
  gtkTemplateContent = import "${self}/modules/data/matugen/_gtk-template.nix" { inherit lib; };
  qtctTemplateContent = import "${self}/modules/data/matugen/_qtct-template.nix" { inherit lib; };
  vscodeTemplateContent = import "${self}/modules/data/matugen/_vscode-template.nix" { inherit lib; };
  antigravitySettingsTemplateContent = import "${self}/modules/data/matugen/_antigravity-settings-template.nix" { inherit lib; };
  footTemplateContent = import "${self}/modules/data/matugen/_foot-template.nix" { inherit lib; };
  vimbTemplateContent = import "${self}/modules/data/matugen/_vimb-template.nix" { inherit lib; };
  vimbConfigTemplateContent = import "${self}/modules/data/matugen/_vimb-config-template.nix" { inherit lib; };
  qutebrowserTemplateContent = import "${self}/modules/data/matugen/_qutebrowser-template.nix" { inherit lib; };
  cavaTemplateContent = import "${self}/modules/data/matugen/_cava-template.nix" { inherit lib; };
  btopTemplateContent = import "${self}/modules/data/matugen/_btop-template.nix" { inherit lib; };
  quickshellTemplateContent = import "${self}/modules/data/matugen/_quickshell-template.nix" { inherit lib; };
  swaylockTemplateContent = import "${self}/modules/data/matugen/_swaylock-template.nix" { inherit lib; };
  dfilesTemplateContent = import "${self}/modules/data/matugen/_dfiles-template.nix" { inherit lib; };
  fastfetchTemplateContent = import "${self}/modules/data/matugen/_fastfetch-template.nix" { inherit self; };
  rovrTemplateContent = import "${self}/modules/data/matugen/_rovr-template.nix" { inherit lib; };
  rovrConfigTemplateContent = import "${self}/modules/data/matugen/_rovr-config-template.nix" { inherit lib; };
  fuzzelTemplateContent = import "${self}/modules/data/matugen/_fuzzel-template.nix" { inherit lib; };
  fnottTemplateContent = import "${self}/modules/data/matugen/_fnott-template.nix" { inherit lib; };
  mangoTemplateContent = import "${self}/modules/data/matugen/_mango-template.nix" { inherit lib; };
  zedTemplateContent = import "${self}/modules/data/matugen/_zed-template.nix" { inherit lib; };

  nvimTemplate = pkgs.writeText "matugen-nvim-template.lua" nvimTemplateContent;
  gtkTemplate = pkgs.writeText "matugen-gtk-template.css" gtkTemplateContent;
  qtctTemplate = pkgs.writeText "matugen-qtct-template.conf" qtctTemplateContent;
  vscodeTemplate = pkgs.writeText "matugen-vscode-template.json" vscodeTemplateContent;
  antigravitySettingsTemplate = pkgs.writeText "matugen-antigravity-settings-template.json" antigravitySettingsTemplateContent;
  footTemplate = pkgs.writeText "matugen-foot-template.ini" footTemplateContent;
  vimbTemplate = pkgs.writeText "matugen-vimb-template.css" vimbTemplateContent;
  vimbConfigTemplate = pkgs.writeText "matugen-vimb-config-template.conf" vimbConfigTemplateContent;
  qutebrowserTemplate = pkgs.writeText "matugen-qutebrowser-template.py" qutebrowserTemplateContent;
  cavaTemplate = pkgs.writeText "matugen-cava-template.cava" cavaTemplateContent;
  btopTemplate = pkgs.writeText "matugen-btop-template.theme" btopTemplateContent;
  quickshellTemplate = pkgs.writeText "matugen-quickshell-template.qml" quickshellTemplateContent;
  swaylockTemplate = pkgs.writeText "matugen-swaylock-template.conf" swaylockTemplateContent;
  dfilesTemplate = pkgs.writeText "matugen-dfiles-template.json" dfilesTemplateContent;
  fastfetchTemplate = pkgs.writeText "matugen-fastfetch-template.jsonc" fastfetchTemplateContent;
  rovrTemplate = pkgs.writeText "matugen-rovr-template.tcss" rovrTemplateContent;
  rovrConfigTemplate = pkgs.writeText "matugen-rovr-config-template.toml" rovrConfigTemplateContent;
  fuzzelTemplate = pkgs.writeText "matugen-fuzzel-template.ini" fuzzelTemplateContent;
  fnottTemplate = pkgs.writeText "matugen-fnott-template.ini" fnottTemplateContent;
  mangoTemplate = pkgs.writeText "matugen-mango-template.conf" mangoTemplateContent;
  zedTemplate = pkgs.writeText "matugen-zed-template.json" zedTemplateContent;

  applyAntigravityTheme = pkgs.writeShellApplication {
    name = "apply-antigravity-theme";
    runtimeInputs = [ pkgs.jq pkgs.coreutils pkgs.perl ];
    text = ''
      set -euo pipefail

      generated="${antigravityColorCustomizations}"
      settings="$HOME/.antigravity-ide/User/settings.json"
      [ -s "$generated" ] || exit 0

      mkdir -p "$(dirname "$settings")"
      if [ -L "$settings" ]; then
        echo "Refusing to replace symlinked Antigravity settings: $settings" >&2
        exit 1
      fi
      [ -f "$settings" ] || printf '{}\\n' > "$settings"

      # Clean JSONC trailing commas that break jq parsing
      perl -0777 -i -pe 's/,\\s*([\\}\\]])/$1/g' "$settings"

      jq --slurpfile theme "$generated" '
        .["workbench.colorTheme"] = ($theme[0]["workbench.colorTheme"] // .["workbench.colorTheme"] // "Dynamic Base16 DankShell")
        | .["workbench.colorCustomizations"] = ((.["workbench.colorCustomizations"] // {}) * ($theme[0]["workbench.colorCustomizations"] // {}))
        | .["editor.tokenColorCustomizations"] = ((.["editor.tokenColorCustomizations"] // {}) * ($theme[0]["editor.tokenColorCustomizations"] // {}))
      ' "$settings" > "$settings.tmp"
      chmod --reference="$settings" "$settings.tmp"
      mv -- "$settings.tmp" "$settings"
    '';
  };

  # Helper to serialize a Nix attrset into a Lua return table literal
  toLuaTable =
    attrs:
    let
      entries = lib.mapAttrsToList (k: v: "  ${k} = \"${toString v}\",") attrs;
    in
    ''
      return {
      ${lib.concatStringsSep "\n" entries}
      }
    '';

  # Default initial Neovim colors generated from pure Nix
  defaultNvimLua = toLuaTable {
    surface = "#${basePalette.base00}";
    on_surface = "#${basePalette.base05}";
    primary = "#${basePalette.base0D}";
    on_primary = "#${basePalette.base00}";
    secondary = "#${basePalette.base04}";
    tertiary = "#${basePalette.base0B}";
    error = "#${basePalette.base08}";
  };

  defaultFuzzelIni = ''
    [colors]
    background=${basePalette.base00}b3
    text=${basePalette.base05}ff
    prompt=${basePalette.base0D}ff
    placeholder=${basePalette.base04}ff
    input=${basePalette.base05}ff
    match=${basePalette.base0D}ff
    selection=${basePalette.base02}ff
    selection-text=${basePalette.base05}ff
    selection-match=${basePalette.base0D}ff
    counter=${basePalette.base04}ff
    border=${basePalette.base0D}ff
  '';

  defaultFnottIni = ''
    min-width=320
    max-width=420
    max-height=0
    stacking-order=bottom-up
    anchor=top-right
    edge-margin-vertical=12
    edge-margin-horizontal=12
    notification-margin=8
    icon-theme=Papirus-Dark
    max-icon-size=48
    selection-helper=fuzzel --dmenu0
    selection-helper-uses-null-separator=yes

    layer=top
    background=${basePalette.base01}e6
    border-color=${basePalette.base0D}ff
    border-radius=14
    border-size=2
    padding-vertical=14
    padding-horizontal=16
    dpi-aware=no

    title-font=DejaVu Sans:size=9:slant=italic
    title-color=${basePalette.base0D}ff
    title-format=<i>%a%A</i>

    summary-font=DejaVu Sans:size=11:weight=bold
    summary-color=${basePalette.base05}ff
    summary-format=<b>%s</b>\n

    body-font=DejaVu Sans:size=10
    body-color=${basePalette.base04}ff
    body-format=%b

    progress-bar-height=6
    progress-color=${basePalette.base0D}ff
    progress-style=bar

    max-timeout=15
    default-timeout=6

    [low]
    background=${basePalette.base00}d9
    border-color=${basePalette.base03}ff
    title-color=${basePalette.base04}ff
    summary-color=${basePalette.base04}ff
    body-color=${basePalette.base04}ff
    max-timeout=10
    default-timeout=4

    [normal]

    [critical]
    layer=overlay
    background=${basePalette.base08}e6
    border-color=${basePalette.base08}ff
    title-color=${basePalette.base07}ff
    summary-color=${basePalette.base07}ff
    body-color=${basePalette.base06}ff
    progress-color=${basePalette.base07}ff
    max-timeout=0
    default-timeout=0
  '';

  defaultMangoColors = ''
    # MangoWM dynamic colors (default fallback before Matugen)
    border_color = 0x${basePalette.base03}ff
    focus_color  = 0x${basePalette.base0D}ff
    urgent_color = 0x${basePalette.base08}ff
  '';

  # Antigravity extension package.json defining the dynamic theme
  antigravityThemePkgJson = builtins.toJSON {
    name = "dms-theme";
    displayName = "Dux Shell Dynamic Theme";
    description = "Dynamic matugen theme automatically updated with wallpaper";
    version = "1.0.0";
    publisher = "dux-shell";
    engines = {
      vscode = "^1.70.0";
    };
    categories = [ "Themes" ];
    contributes = {
      themes = [
        {
          label = "Dynamic Base16 DankShell";
          uiTheme = "vs-dark";
          path = "./themes/dankshell-dark.json";
        }
      ];
    };
  };

in
{
  home.packages = [
    pkgs.matugen
  ];

  # Expose global color scheme attributes for Nix configs to use as static defaults
  _module.args.themeColors = basePalette;

  # Link templates into ~/.config/matugen/templates/
  xdg.configFile."matugen/templates/nvim.lua".source = nvimTemplate;
  xdg.configFile."matugen/templates/gtk.css".source = gtkTemplate;
  xdg.configFile."matugen/templates/qtct.conf".source = qtctTemplate;
  xdg.configFile."matugen/templates/vscode-theme.json".source = vscodeTemplate;
  xdg.configFile."matugen/templates/antigravity-settings.json".source = antigravitySettingsTemplate;
  xdg.configFile."matugen/templates/foot.ini".source = footTemplate;
  xdg.configFile."matugen/templates/vimb-colors.css".source = vimbTemplate;
  xdg.configFile."matugen/templates/vimb-theme.conf".source = vimbConfigTemplate;
  xdg.configFile."matugen/templates/qutebrowser.py".source = qutebrowserTemplate;
  xdg.configFile."matugen/templates/cava.cava".source = cavaTemplate;
  xdg.configFile."matugen/templates/btop.theme".source = btopTemplate;
  xdg.configFile."matugen/templates/quickshell-colors.qml".source = quickshellTemplate;
  xdg.configFile."matugen/templates/swaylock.conf".source = swaylockTemplate;
  xdg.configFile."matugen/templates/dfiles-theme.json".source = dfilesTemplate;
  xdg.configFile."matugen/templates/fastfetch.jsonc".source = fastfetchTemplate;
  xdg.configFile."matugen/templates/rovr.tcss".source = rovrTemplate;
  xdg.configFile."matugen/templates/rovr-config.toml".source = rovrConfigTemplate;
  xdg.configFile."matugen/templates/fuzzel.ini".source = fuzzelTemplate;
  xdg.configFile."matugen/templates/fnott.ini".source = fnottTemplate;
  xdg.configFile."matugen/templates/mango.conf".source = mangoTemplate;
  xdg.configFile."matugen/templates/zed.json".source = zedTemplate;

  # Declaratively generate ~/.config/matugen/config.toml
  xdg.configFile."matugen/config.toml".source = tomlFormat.generate "matugen-config" {
    config = { };

    templates = {
      neovim = {
        input_path = "${homeDir}/.config/matugen/templates/nvim.lua";
        output_path = "${homeDir}/.config/nvim/lua/matugen-colors.lua";
      };
      gtk3 = {
        input_path = "${homeDir}/.config/matugen/templates/gtk.css";
        output_path = "${homeDir}/.config/gtk-3.0/gtk.css";
      };
      gtk4 = {
        input_path = "${homeDir}/.config/matugen/templates/gtk.css";
        output_path = "${homeDir}/.config/gtk-4.0/gtk.css";
      };
      qt5ct = {
        input_path = "${homeDir}/.config/matugen/templates/qtct.conf";
        output_path = "${homeDir}/.config/qt5ct/colors/matugen.conf";
      };
      qt6ct = {
        input_path = "${homeDir}/.config/matugen/templates/qtct.conf";
        output_path = "${homeDir}/.config/qt6ct/colors/matugen.conf";
      };
      antigravity = {
        input_path = "${homeDir}/.config/matugen/templates/vscode-theme.json";
        output_path = "${homeDir}/.antigravity-ide/extensions/dux-shell.dms-theme-1.0.0/themes/dankshell-dark.json";
      };
      antigravity-settings = {
        input_path = "${homeDir}/.config/matugen/templates/antigravity-settings.json";
        output_path = antigravityColorCustomizations;
      };
      foot = {
        input_path = "${homeDir}/.config/matugen/templates/foot.ini";
        output_path = "${homeDir}/.config/foot/colors.ini";
      };
      vimb = {
        input_path = "${homeDir}/.config/matugen/templates/vimb-colors.css";
        output_path = "${homeDir}/.config/vimb/style.css";
      };
      vimb-config = {
        input_path = "${homeDir}/.config/matugen/templates/vimb-theme.conf";
        output_path = "${homeDir}/.config/vimb/theme-colors.conf";
      };
      qutebrowser = {
        input_path = "${homeDir}/.config/matugen/templates/qutebrowser.py";
        output_path = "${homeDir}/.config/qutebrowser/matugen-colors.py";
      };
      cava = {
        input_path = "${homeDir}/.config/matugen/templates/cava.cava";
        output_path = "${homeDir}/.config/cava/colors.cava";
      };
      btop = {
        input_path = "${homeDir}/.config/matugen/templates/btop.theme";
        output_path = "${homeDir}/.config/btop/themes/matugen.theme";
      };
      quickshell = {
        input_path = "${homeDir}/.config/matugen/templates/quickshell-colors.qml";
        output_path = "${homeDir}/.config/quickshell/MatugenColors.qml";
      };
      swaylock = {
        input_path = "${homeDir}/.config/matugen/templates/swaylock.conf";
        output_path = "${homeDir}/.config/swaylock/config";
      };
      dfiles = {
        input_path = "${homeDir}/.config/matugen/templates/dfiles-theme.json";
        output_path = "${homeDir}/.config/dfiles/theme.json";
      };
      fastfetch = {
        input_path = "${homeDir}/.config/matugen/templates/fastfetch.jsonc";
        output_path = "${homeDir}/.config/fastfetch/config.jsonc";
      };
      rovr = {
        input_path = "${homeDir}/.config/matugen/templates/rovr.tcss";
        output_path = "${homeDir}/.config/rovr/themes/matugen.tcss";
      };
      rovr_config = {
        input_path = "${homeDir}/.config/matugen/templates/rovr-config.toml";
        output_path = "${homeDir}/.config/rovr/config.toml";
      };
      fuzzel = {
        input_path = "${homeDir}/.config/matugen/templates/fuzzel.ini";
        output_path = "${homeDir}/.config/fuzzel/colors.ini";
      };
      fnott = {
        input_path = "${homeDir}/.config/matugen/templates/fnott.ini";
        output_path = "${homeDir}/.config/fnott/fnott.ini";
        post_hook = "systemctl --user restart fnott.service || true";
      };
      mango = {
        input_path = "${homeDir}/.config/matugen/templates/mango.conf";
        output_path = "${homeDir}/.config/mango/colors.conf";
        post_hook = "mmsg dispatch reload_config || true";
      };
      zed = {
        input_path = "${homeDir}/.config/matugen/templates/zed.json";
        output_path = "${homeDir}/.config/zed/themes/dank-zed-theme.json";
      };
    };
  };

  # Ensure state directory, writable color files, and Antigravity extension structure exist on activation
  home.activation.matugenSetup = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    STATE_DIR="$HOME/.local/state/matugen"
    mkdir -p "$STATE_DIR"
    mkdir -p "$HOME/.config/nvim/lua"
    mkdir -p "$HOME/.config/gtk-3.0"
    mkdir -p "$HOME/.config/gtk-4.0"
    mkdir -p "$HOME/.config/qt5ct/colors"
    mkdir -p "$HOME/.config/qt6ct/colors"
    mkdir -p "${config.xdg.stateHome}/dms-theme"
    mkdir -p "$HOME/.config/foot"
    mkdir -p "$HOME/.config/vimb"
    mkdir -p "$HOME/.config/qutebrowser"
    mkdir -p "$HOME/.config/cava"
    mkdir -p "$HOME/.config/btop/themes"
    mkdir -p "$HOME/.config/quickshell"
    mkdir -p "$HOME/.config/swaylock"
    mkdir -p "$HOME/.config/fastfetch"
    mkdir -p "$HOME/.config/rovr/themes"
    mkdir -p "$HOME/.config/fuzzel"
    mkdir -p "$HOME/.config/fnott"
    mkdir -p "$HOME/.config/mango"
    mkdir -p "$HOME/.config/zed/themes"

    if [ -L "$HOME/.config/rovr/config.toml" ]; then
      rm -f "$HOME/.config/rovr/config.toml"
    fi
    if [ ! -f "$HOME/.config/rovr/themes/matugen.tcss" ] || [ ! -f "$HOME/.config/rovr/config.toml" ]; then
      ${pkgs.matugen}/bin/matugen -c "${rovrInitialMatugenConfig}" color hex "#6750A4" -m dark || true
    fi

    # Antigravity extension layout
    AG_EXT_DIR="$HOME/.antigravity-ide/extensions/dux-shell.dms-theme-1.0.0"
    mkdir -p "$AG_EXT_DIR/themes"
    cat << 'PKGJSON_EOF' > "$AG_EXT_DIR/package.json"
${antigravityThemePkgJson}
PKGJSON_EOF

    if [ ! -f "$STATE_DIR/mode" ]; then
      echo "dark" > "$STATE_DIR/mode"
    fi

    # Initialize mutable color files if they do not exist, or clean up any read-only nix store symlinks
    if [ -L "$HOME/.config/nvim/lua/matugen-colors.lua" ]; then
      rm -f "$HOME/.config/nvim/lua/matugen-colors.lua"
    fi
    if [ ! -f "$HOME/.config/nvim/lua/matugen-colors.lua" ]; then
      cat ${pkgs.writeText "default-nvim.lua" defaultNvimLua} > "$HOME/.config/nvim/lua/matugen-colors.lua"
      chmod 644 "$HOME/.config/nvim/lua/matugen-colors.lua"
    fi
    if [ -L "$HOME/.config/fuzzel/colors.ini" ]; then
      rm -f "$HOME/.config/fuzzel/colors.ini"
    fi
    if [ ! -f "$HOME/.config/fuzzel/colors.ini" ]; then
      cat ${pkgs.writeText "default-fuzzel.ini" defaultFuzzelIni} > "$HOME/.config/fuzzel/colors.ini"
      chmod 644 "$HOME/.config/fuzzel/colors.ini"
    fi
    if [ -L "$HOME/.config/fnott/fnott.ini" ]; then
      rm -f "$HOME/.config/fnott/fnott.ini"
    fi
    if [ ! -f "$HOME/.config/fnott/fnott.ini" ]; then
      cat ${pkgs.writeText "default-fnott.ini" defaultFnottIni} > "$HOME/.config/fnott/fnott.ini"
      chmod 644 "$HOME/.config/fnott/fnott.ini"
    fi
    if [ -L "$HOME/.config/mango/colors.conf" ]; then
      rm -f "$HOME/.config/mango/colors.conf"
    fi
    if [ ! -f "$HOME/.config/mango/colors.conf" ]; then
      cat ${pkgs.writeText "default-mango-colors.conf" defaultMangoColors} > "$HOME/.config/mango/colors.conf"
      chmod 644 "$HOME/.config/mango/colors.conf"
    fi
  '';

  systemd.user.services.antigravity-theme-sync = {
    Unit.Description = "Merge Matugen-generated colors into Antigravity user settings";
    Service = {
      Type = "oneshot";
      ExecStart = "${applyAntigravityTheme}/bin/apply-antigravity-theme";
    };
    Install.WantedBy = [ "default.target" ];
  };

  systemd.user.paths.antigravity-theme-sync = {
    Unit.Description = "Watch the Matugen-generated Antigravity palette";
    Path = {
      PathChanged = antigravityColorCustomizations;
      Unit = "antigravity-theme-sync.service";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
