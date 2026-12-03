{ lib }:

let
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
in
toLuaTable {
  surface = "{{colors.surface.default.hex}}";
  on_surface = "{{colors.on_surface.default.hex}}";
  primary = "{{colors.primary.default.hex}}";
  on_primary = "{{colors.on_primary.default.hex}}";
  secondary = "{{colors.secondary.default.hex}}";
  tertiary = "{{colors.tertiary.default.hex}}";
  error = "{{colors.error.default.hex}}";
}
