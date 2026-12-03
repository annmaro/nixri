{ ... }:
let
  mkTheme = { name, appearance, mode, transparent ? false }:
    let
      c = token: "{{colors.${token}.${mode}.hex}}";
      h = token: "{{colors.${token}.${mode}.hex_stripped}}";
      bgAlpha = if transparent then "cc" else "";
      panelAlpha = if transparent then "dd" else "";
      bgAppearance = if transparent then "blurred" else "opaque";
    in
    {
      inherit name appearance;
      style = {
        accents = [
          (c "primary")
          (c "secondary")
          (c "tertiary")
        ];
        "background.appearance" = bgAppearance;
        border = c "outline_variant";
        "border.variant" = c "outline";
        "border.focused" = c "primary";
        "border.selected" = c "primary";
        "border.transparent" = null;
        "border.disabled" = "#${h "outline_variant"}60";
        "elevated_surface.background" = "#${h "surface_container_high"}${panelAlpha}";
        "surface.background" = "#${h "surface"}${bgAlpha}";
        background = "#${h "surface"}${bgAlpha}";
        "element.background" = "#${h "surface_container"}${panelAlpha}";
        "element.hover" = "#${h "surface_container_high"}${panelAlpha}";
        "element.active" = c "surface_container_highest";
        "element.selected" = c "primary_container";
        "element.disabled" = c "surface_container_highest";
        "drop_target.background" = "#${h "primary"}40";
        "ghost_element.background" = null;
        "ghost_element.hover" = "#${h "surface_container"}80";
        "ghost_element.active" = c "surface_container_high";
        "ghost_element.selected" = "#${h "primary_container"}80";
        "ghost_element.disabled" = "#${h "surface_container_highest"}60";
        text = c "on_surface";
        "text.muted" = c "on_surface_variant";
        "text.placeholder" = "#${h "on_surface_variant"}99";
        "text.disabled" = "#${h "on_surface"}60";
        "text.accent" = c "primary";
        icon = c "on_surface";
        "icon.muted" = c "on_surface_variant";
        "icon.disabled" = "#${h "on_surface"}60";
        "icon.placeholder" = "#${h "on_surface_variant"}80";
        "icon.accent" = c "primary";
        "status_bar.background" = "#${h "surface"}${bgAlpha}";
        "title_bar.background" = "#${h "surface"}${bgAlpha}";
        "title_bar.inactive_background" = "#${h "surface"}${bgAlpha}";
        "toolbar.background" = "#${h "surface"}${bgAlpha}";
        "tab_bar.background" = "#${h "surface"}${bgAlpha}";
        "tab.inactive_background" = "#${h "surface"}${bgAlpha}";
        "tab.active_background" = "#${h "surface_container_low"}${bgAlpha}";
        "search.match_background" = "#${h "tertiary"}50";
        "search.active_match_background" = "#${h "primary"}66";
        "panel.background" = "#${h "surface"}${bgAlpha}";
        "panel.focused_border" = null;
        "pane.focused_border" = null;
        "scrollbar.thumb.background" = "#${h "on_surface_variant"}50";
        "scrollbar.thumb.hover_background" = "#${h "on_surface_variant"}80";
        "scrollbar.thumb.border" = "#${h "outline_variant"}40";
        "scrollbar.track.background" = null;
        "scrollbar.track.border" = "#${h "outline_variant"}20";
        "editor.foreground" = c "on_surface";
        "editor.background" = "#${h "surface"}${bgAlpha}";
        "editor.gutter.background" = "#${h "surface"}${bgAlpha}";
        "editor.subheader.background" = "#${h "surface"}${bgAlpha}";
        "editor.indent_guide" = "#${h "outline_variant"}33";
        "editor.indent_guide_active" = "#${h "primary"}99";
        "editor.active_line.background" = "#${h "surface_container"}66";
        "editor.highlighted_line.background" = "#${h "surface_container"}66";
        "editor.line_number" = c "outline";
        "editor.active_line_number" = c "primary";
        "editor.invisible" = "#${h "outline_variant"}44";
        "editor.wrap_guide" = "#${h "outline_variant"}33";
        "editor.active_wrap_guide" = "#${h "outline"}80";
        "editor.document_highlight.read_background" = "#${h "primary_container"}60";
        "editor.document_highlight.write_background" = "#${h "secondary_container"}80";
        "terminal.background" = "#${h "surface"}${bgAlpha}";
        "terminal.foreground" = c "on_surface";
        "terminal.bright_foreground" = c "on_surface";
        "terminal.dim_foreground" = c "on_surface_variant";
        "terminal.ansi.black" = c "surface_container_lowest";
        "terminal.ansi.bright_black" = c "outline";
        "terminal.ansi.dim_black" = c "surface";
        "terminal.ansi.red" = c "error";
        "terminal.ansi.bright_red" = c "error";
        "terminal.ansi.dim_red" = c "error";
        "terminal.ansi.green" = c "tertiary";
        "terminal.ansi.bright_green" = c "tertiary";
        "terminal.ansi.dim_green" = c "tertiary";
        "terminal.ansi.yellow" = c "secondary";
        "terminal.ansi.bright_yellow" = c "secondary";
        "terminal.ansi.dim_yellow" = c "secondary";
        "terminal.ansi.blue" = c "primary";
        "terminal.ansi.bright_blue" = c "primary";
        "terminal.ansi.dim_blue" = c "primary";
        "terminal.ansi.magenta" = c "tertiary";
        "terminal.ansi.bright_magenta" = c "tertiary";
        "terminal.ansi.dim_magenta" = c "tertiary";
        "terminal.ansi.cyan" = c "secondary";
        "terminal.ansi.bright_cyan" = c "secondary";
        "terminal.ansi.dim_cyan" = c "secondary";
        "terminal.ansi.white" = c "on_surface";
        "terminal.ansi.bright_white" = c "on_surface";
        "terminal.ansi.dim_white" = c "on_surface_variant";
        "link_text.hover" = c "primary";
        "version_control.added" = c "tertiary";
        "version_control.modified" = c "secondary";
        "version_control.word_added" = "#${h "tertiary"}33";
        "version_control.word_deleted" = "#${h "error"}33";
        "version_control.deleted" = c "error";
        conflict = c "error";
        "conflict.background" = "#${h "error_container"}80";
        "conflict.border" = c "error";
        created = c "tertiary";
        "created.background" = "#${h "tertiary"}1A";
        "created.border" = c "tertiary";
        deleted = c "error";
        "deleted.background" = "#${h "error"}1A";
        "deleted.border" = c "error";
        error = c "error";
        "error.background" = c "error_container";
        "error.border" = c "error";
        hidden = c "outline_variant";
        "hidden.background" = "#${h "outline_variant"}1A";
        "hidden.border" = "#${h "outline_variant"}60";
        hint = c "primary";
        "hint.background" = "#${h "primary_container"}80";
        "hint.border" = c "outline_variant";
        ignored = "#${h "on_surface_variant"}60";
        "ignored.background" = "#${h "surface_container_highest"}40";
        "ignored.border" = "#${h "outline_variant"}40";
        info = c "primary";
        "info.background" = "#${h "primary_container"}80";
        "info.border" = c "outline_variant";
        modified = c "secondary";
        "modified.background" = "#${h "secondary"}1A";
        "modified.border" = c "secondary";
        predictive = "#${h "on_surface_variant"}80";
        "predictive.border" = c "outline";
        "predictive.background" = "#${h "surface_container_highest"}80";
        renamed = c "primary";
        "renamed.border" = c "primary";
        "renamed.background" = "#${h "primary"}1A";
        success = c "tertiary";
        "success.background" = "#${h "tertiary"}1A";
        "success.border" = c "tertiary";
        unreachable = "#${h "on_surface_variant"}60";
        "unreachable.background" = "#${h "surface_container_highest"}40";
        "unreachable.border" = "#${h "outline_variant"}60";
        warning = c "secondary";
        "warning.background" = "#${h "secondary_container"}80";
        "warning.border" = c "secondary";
        players = [
          { cursor = c "primary"; background = "#${h "primary"}80"; selection = "#${h "primary"}3D"; }
          { cursor = c "secondary"; background = "#${h "secondary"}80"; selection = "#${h "secondary"}3D"; }
          { cursor = c "tertiary"; background = "#${h "tertiary"}80"; selection = "#${h "tertiary"}3D"; }
          { cursor = c "error"; background = "#${h "error"}80"; selection = "#${h "error"}3D"; }
        ];
        syntax = {
          attribute = { color = c "secondary"; font_style = "italic"; font_weight = null; };
          boolean = { color = c "tertiary"; font_style = null; font_weight = null; };
          comment = { color = c "outline"; font_style = "italic"; font_weight = null; };
          "comment.doc" = { color = c "outline"; font_style = "italic"; font_weight = null; };
          constant = { color = c "tertiary"; font_style = null; font_weight = null; };
          constructor = { color = c "primary"; font_style = null; font_weight = null; };
          embedded = { color = c "on_surface"; font_style = null; font_weight = null; };
          emphasis = { color = c "primary"; font_style = "italic"; font_weight = null; };
          "emphasis.strong" = { color = c "tertiary"; font_style = null; font_weight = 700; };
          enum = { color = c "secondary"; font_style = null; font_weight = null; };
          function = { color = c "primary"; font_style = null; font_weight = null; };
          keyword = { color = c "primary"; font_style = "italic"; font_weight = null; };
          label = { color = c "secondary"; font_style = null; font_weight = null; };
          link_text = { color = c "primary"; font_style = "italic"; font_weight = null; };
          link_uri = { color = c "tertiary"; font_style = "normal"; font_weight = null; };
          number = { color = c "tertiary"; font_style = null; font_weight = null; };
          operator = { color = c "secondary"; font_style = null; font_weight = null; };
          property = { color = c "on_surface"; font_style = null; font_weight = null; };
          punctuation = { color = c "on_surface_variant"; font_style = null; font_weight = null; };
          "punctuation.bracket" = { color = c "outline"; font_style = null; font_weight = null; };
          "punctuation.delimiter" = { color = c "outline"; font_style = null; font_weight = null; };
          "punctuation.list_marker" = { color = c "primary"; font_style = null; font_weight = null; };
          "punctuation.special" = { color = c "secondary"; font_style = null; font_weight = null; };
          selector = { color = c "secondary"; font_style = null; font_weight = null; };
          "selector.pseudo" = { color = c "primary"; font_style = null; font_weight = null; };
          string = { color = c "tertiary"; font_style = null; font_weight = null; };
          "string.escape" = { color = c "secondary"; font_style = null; font_weight = null; };
          "string.regex" = { color = c "tertiary"; font_style = null; font_weight = null; };
          "string.special" = { color = c "secondary"; font_style = null; font_weight = null; };
          "string.special.symbol" = { color = c "secondary"; font_style = null; font_weight = null; };
          tag = { color = c "primary"; font_style = null; font_weight = null; };
          "text.literal" = { color = c "tertiary"; font_style = null; font_weight = null; };
          title = { color = c "primary"; font_style = null; font_weight = 700; };
          type = { color = c "secondary"; font_style = "italic"; font_weight = null; };
          variable = { color = c "on_surface"; font_style = null; font_weight = null; };
          "variable.special" = { color = c "tertiary"; font_style = null; font_weight = null; };
          variant = { color = c "primary"; font_style = null; font_weight = null; };
        };
      };
    };
in
builtins.toJSON {
  "$schema" = "https://zed.dev/schema/themes/v0.2.0.json";
  name = "Dynamic Base16 DankShell";
  author = "Adarsh219";
  themes = [
    (mkTheme { name = "DankShell Dark"; appearance = "dark"; mode = "dark"; })
    (mkTheme { name = "DankShell Light"; appearance = "light"; mode = "light"; })
    (mkTheme { name = "DankShell Dark Transparent"; appearance = "dark"; mode = "dark"; transparent = true; })
    (mkTheme { name = "DankShell Light Transparent"; appearance = "light"; mode = "light"; transparent = true; })
  ];
}
