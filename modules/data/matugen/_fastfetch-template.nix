{ self }:
''
  {
    "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
    "logo": {
      "source": "${self}/modules/data/terminal/nixos-logo.png",
      "type": "sixel"
    },
    "display": {
      "separator": " ── ",
      "color": {
        "keys": "{{colors.primary.default.hex}}",
        "title": "{{colors.secondary.default.hex}}",
        "separator": "{{colors.outline.default.hex}}",
        "output": "{{colors.on_surface.default.hex}}"
      }
    },
    "modules": [
      {
        "type": "title",
        "color": {
          "user": "{{colors.primary.default.hex}}",
          "at": "{{colors.outline.default.hex}}",
          "host": "{{colors.secondary.default.hex}}"
        }
      },
      "break",
      {
        "type": "os",
        "key": "󱄅 os",
        "keyColor": "{{colors.primary.default.hex}}"
      },
      {
        "type": "kernel",
        "key": "󰌽 kernel",
        "keyColor": "{{colors.secondary.default.hex}}"
      },
      {
        "type": "uptime",
        "key": "󱎫 uptime",
        "keyColor": "{{colors.tertiary.default.hex}}"
      },
      {
        "type": "packages",
        "key": "󰏖 packages",
        "keyColor": "{{colors.primary.default.hex}}"
      },
      {
        "type": "shell",
        "key": "󱆃 shell",
        "keyColor": "{{colors.secondary.default.hex}}"
      },
      "break",
      {
        "type": "cpu",
        "key": "󰻠 cpu",
        "keyColor": "{{colors.primary.default.hex}}"
      },
      {
        "type": "gpu",
        "key": "󰢮 gpu",
        "keyColor": "{{colors.secondary.default.hex}}"
      },
      {
        "type": "memory",
        "key": "󰍛 memory",
        "keyColor": "{{colors.tertiary.default.hex}}"
      },
      {
        "type": "wm",
        "key": " wm",
        "keyColor": "{{colors.secondary.default.hex}}"
      },
      {
        "type": "terminal",
        "key": " terminal",
        "keyColor": "{{colors.on_surface.default.hex}}"
      },
      "break",
      {
        "type": "colors",
        "symbol": "circle",
        "paddingLeft": 2
      }
    ]
  }
''
