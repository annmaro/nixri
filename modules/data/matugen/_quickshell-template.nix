{ ... }:
''
  import QtQuick

  QtObject {
      id: colors

      property color surface: "{{colors.surface.default.hex}}"
      property color surfaceContainerLow: "{{colors.surface_container_low.default.hex}}"
      property color surfaceContainer: "{{colors.surface_container.default.hex}}"
      property color surfaceContainerHigh: "{{colors.surface_container_high.default.hex}}"
      property color surfaceContainerHighest: "{{colors.surface_container_highest.default.hex}}"

      property color colorOnSurface: "{{colors.on_surface.default.hex}}"
      property color colorOnSurfaceVariant: "{{colors.on_surface_variant.default.hex}}"
      property color outline: "{{colors.outline.default.hex}}"
      property color outlineVariant: "{{colors.outline_variant.default.hex}}"

      property color primary: "{{colors.primary.default.hex}}"
      property color colorOnPrimary: "{{colors.on_primary.default.hex}}"
      property color secondary: "{{colors.secondary.default.hex}}"
      property color tertiary: "{{colors.tertiary.default.hex}}"
      property color error: "{{colors.error.default.hex}}"

      // Backward-compatible alias properties
      property color onSurface: colorOnSurface
      property color onSurfaceVariant: colorOnSurfaceVariant
      property color onPrimary: colorOnPrimary

      // Semantic aliases for Quickshell overlays (opacity matches foot terminal: 0.70)
      property color background: Qt.rgba(surface.r, surface.g, surface.b, 0.70)
      property color foreground: colorOnSurface
      property color muted: outline
      property color accent: primary
      property color badge: surfaceContainerHigh
  }
''
