{ ... }:
''
  {
    "workbench.colorTheme": "Dynamic Base16 DankShell",
    "workbench.colorCustomizations": {
      "editor.background": "{{colors.surface.default.hex}}",
      "editor.foreground": "{{colors.on_surface.default.hex}}",
      "editorLineNumber.foreground": "{{colors.outline.default.hex}}",
      "editorLineNumber.activeForeground": "{{colors.on_surface.default.hex}}",
      "editorCursor.foreground": "{{colors.primary.default.hex}}",
      "editor.selectionBackground": "{{colors.primary_container.default.hex}}80",
      "activityBar.background": "{{colors.surface_container_low.default.hex}}",
      "activityBar.foreground": "{{colors.on_surface.default.hex}}",
      "activityBarBadge.background": "{{colors.primary.default.hex}}",
      "activityBarBadge.foreground": "{{colors.on_primary.default.hex}}",
      "sideBar.background": "{{colors.surface_container_low.default.hex}}",
      "sideBar.foreground": "{{colors.on_surface.default.hex}}",
      "sideBarTitle.foreground": "{{colors.primary.default.hex}}",
      "statusBar.background": "{{colors.surface_container_low.default.hex}}",
      "statusBar.foreground": "{{colors.on_surface.default.hex}}",
      "titleBar.activeBackground": "{{colors.surface_container_low.default.hex}}",
      "titleBar.activeForeground": "{{colors.on_surface.default.hex}}",
      "[Dynamic Base16 DankShell]": {
        "editor.background": "{{colors.surface.default.hex}}",
        "editor.foreground": "{{colors.on_surface.default.hex}}",
        "editorLineNumber.foreground": "{{colors.outline.default.hex}}",
        "editorLineNumber.activeForeground": "{{colors.on_surface.default.hex}}",
        "editorCursor.foreground": "{{colors.primary.default.hex}}",
        "editor.selectionBackground": "{{colors.primary_container.default.hex}}80",
        "activityBar.background": "{{colors.surface_container_low.default.hex}}",
        "activityBar.foreground": "{{colors.on_surface.default.hex}}",
        "activityBarBadge.background": "{{colors.primary.default.hex}}",
        "activityBarBadge.foreground": "{{colors.on_primary.default.hex}}",
        "sideBar.background": "{{colors.surface_container_low.default.hex}}",
        "sideBar.foreground": "{{colors.on_surface.default.hex}}",
        "sideBarTitle.foreground": "{{colors.primary.default.hex}}",
        "statusBar.background": "{{colors.surface_container_low.default.hex}}",
        "statusBar.foreground": "{{colors.on_surface.default.hex}}",
        "titleBar.activeBackground": "{{colors.surface_container_low.default.hex}}",
        "titleBar.activeForeground": "{{colors.on_surface.default.hex}}"
      }
    },
    "editor.tokenColorCustomizations": {
      "textMateRules": [
        {
          "scope": ["comment"],
          "settings": { "foreground": "{{colors.outline.default.hex}}", "fontStyle": "italic" }
        },
        {
          "scope": ["keyword", "storage.type", "storage.modifier"],
          "settings": { "foreground": "{{colors.primary.default.hex}}" }
        },
        {
          "scope": ["string", "string.quoted"],
          "settings": { "foreground": "{{colors.tertiary.default.hex}}" }
        },
        {
          "scope": ["entity.name.function", "support.function"],
          "settings": { "foreground": "{{colors.secondary.default.hex}}" }
        },
        {
          "scope": ["variable", "variable.parameter"],
          "settings": { "foreground": "{{colors.on_surface.default.hex}}" }
        },
        {
          "scope": ["constant.numeric", "constant.language"],
          "settings": { "foreground": "{{colors.primary.default.hex}}" }
        }
      ],
      "[Dynamic Base16 DankShell]": {
        "textMateRules": [
          {
            "scope": ["comment"],
            "settings": { "foreground": "{{colors.outline.default.hex}}", "fontStyle": "italic" }
          },
          {
            "scope": ["keyword", "storage.type", "storage.modifier"],
            "settings": { "foreground": "{{colors.primary.default.hex}}" }
          },
          {
            "scope": ["string", "string.quoted"],
            "settings": { "foreground": "{{colors.tertiary.default.hex}}" }
          },
          {
            "scope": ["entity.name.function", "support.function"],
            "settings": { "foreground": "{{colors.secondary.default.hex}}" }
          },
          {
            "scope": ["variable", "variable.parameter"],
            "settings": { "foreground": "{{colors.on_surface.default.hex}}" }
          },
          {
            "scope": ["constant.numeric", "constant.language"],
            "settings": { "foreground": "{{colors.primary.default.hex}}" }
          }
        ]
      }
    }
  }
''
