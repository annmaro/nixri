<a name="top"></a>
<p align="center">
  <img src="https://cdn.simpleicons.org/nixos/5277C3" alt="NixOS Logo" width="102" height="102" />
</p>

<p align="center">
  <a href="https://github.com/mangowm/mango">
    <img src="https://img.shields.io/badge/WM-Mango-ff9e3b?style=for-the-badge&labelColor=363a4f&logo=wayland&logoColor=ff9e3b" alt="Mango" />
  </a>
  <a href="https://quickshell.outfoxxed.me">
    <img src="https://img.shields.io/badge/SHELL-DashQ-babbf1?style=for-the-badge&labelColor=363a4f&logo=materialdesign&logoColor=babbf1" alt="DashQ" />
  </a>
  <a href="https://nixos.org">
    <img src="https://img.shields.io/badge/NIXOS-UNSTABLE-81c8be?style=for-the-badge&labelColor=363a4f&logo=nixos&logoColor=81c8be" alt="NixOS" />
  </a>
  <a href="https://codeberg.org/annmaro/nixri/src/branch/main/LICENSE.md">
    <img src="https://img.shields.io/badge/LICENSE-MIT-ef9f76?style=for-the-badge&labelColor=363a4f&logo=opensourceinitiative&logoColor=ef9f76" alt="License" />
  </a>
</p>

A modular NixOS configuration built around **flake-parts**, **import-tree**, **Home Manager**, the **Mango** Wayland compositor (**mangowm**), and **DashQ** (a Quickshell-based desktop shell) with end-to-end **Matugen dynamic theming**.

The configuration is designed to keep system modules, user modules, package helpers, data files, and host-specific hardware clearly separated while remaining reusable for additional hosts and users.

## Screenshots

<p align="center">
  <a href="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview1.png" target="_blank">
    <img src="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview1.png" width="800" alt="NixOS configuration preview 1" />
  </a>
</p>

<p align="center">
  <a href="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview2.png" target="_blank">
    <img src="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview2.png" width="800" alt="NixOS configuration preview 2" />
  </a>
</p>

<details>
<summary>More screenshots</summary>

<p align="center">
  <a href="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview3.png" target="_blank">
    <img src="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview3.png" width="800" alt="NixOS configuration preview 3" />
  </a>
</p>

<p align="center">
  <a href="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview4.png" target="_blank">
    <img src="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview4.png" width="800" alt="NixOS configuration preview 4" />
  </a>
</p>

<p align="center">
  <a href="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview5.png" target="_blank">
    <img src="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview5.png" width="800" alt="NixOS configuration preview 5" />
  </a>
</p>

<p align="center">
  <a href="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview6.png" target="_blank">
    <img src="https://pub-c000222373344dedae69e5a9b8176bb6.r2.dev/Preview6.png" width="800" alt="NixOS configuration preview 6" />
  </a>
</p>

</details>

## Table of Contents

- [Features](#features)
- [Repository Structure](#repository-structure)
  - [Import Boundaries](#import-boundaries)
  - [Dynamic Theming](#dynamic-theming)
  - [Overlays](#overlays)
  - [Mango Configuration](#mango-configuration)
  - [Settings](#settings)
- [Installation](#installation)
- [Secrets](#secrets)
- [Validation](#validation)
- [Rollbacks](#rollbacks)
- [Keybindings](#keybindings)
- [License](#license)
- [Credits](#credits)

## Features

- NixOS unstable with a locked flake input set (`nixpkgs-stable` also available for fallback).
- `flake-parts` for composing flake-level modules.
- `import-tree` for controlled module discovery.
- **Mango** (`mangowm`) modern Wayland compositor with layout switching (scroller, tile, monocle, deck).
- **DashQ** Quickshell desktop shell integration (bar widgets, weather, clipboard, system info, notifications, and control center popups).
- **Fuzzel** for application launching, logout menu (`fuzzel-logout`), and keybindings cheatsheet (`fuzzel-keybinds`).
- **Fnott** Wayland notification daemon managed via systemd user service.
- **Waytrogen** wallpaper picker paired with **gSlapper** (video wallpapers) and **awww** (static wallpapers).
- Complete **Matugen Material You dynamic theming** across:
  - **GTK3 & GTK4** (Thunar, Libadwaita dialogs, dynamic Papirus-Dark folder accent symlinks, with live CSS reloading).
  - **Qt5 & Qt6** via `qt5ct`/`qt6ct` and the `Fusion` style palette.
  - **Mango**, **DashQ (Quickshell)**, **Fuzzel**, **Fnott**, and **Swaylock**.
  - **Browsers**: **Qutebrowser**, and **Vimb**.
  - **Editors & IDEs**: **Neovim** (`nvf`/`nvchad4nix`), **Zed**, and **Antigravity / VS Code**.
  - **Terminal & CLI**: **Foot**, **Btop**, **Cava**, **Fastfetch**, and **Rovr**.
- Home Manager modules shared across users.
- Typed `systemSettings` and per-user `homeSettings` options.
- Intel laptop and AMD desktop GPU profiles.
- Agenix-managed secrets.
- Declarative terminal, editor, CLI, media apps, and self-hosted services (Forgejo, Komga, Ollama, Pi-hole, Opodsync, etc.).
- Optional gaming support.

## Repository Structure

```text
.
├── assets/
├── flake.nix
├── flake.lock
├── LICENSE.md
├── flake-modules/
│   ├── devshell.nix
│   ├── hosts.nix
│   └── overlays.nix
├── hosts/
│   ├── common.nix
│   ├── laptop/
│   │   ├── default.nix
│   │   └── hardware-configuration.nix
│   └── desktop/
│       ├── default.nix
│       └── hardware-configuration.nix
├── modules/
│   ├── core/
│   │   └── settings.nix
│   ├── data/
│   │   ├── browser/
│   │   │   ├── bookmarks.nix
│   │   │   ├── extensions.nix
│   │   │   ├── firefox-policies.nix
│   │   │   ├── firefox-search.nix
│   │   │   ├── firefox-settings.nix
│   │   │   └── firefox-usertheme.nix
│   │   ├── mango/
│   │   │   ├── animations.nix
│   │   │   ├── binds.nix
│   │   │   ├── monitors.nix
│   │   │   ├── rules.nix
│   │   │   └── settings.nix
│   │   ├── matugen/
│   │   │   ├── _antigravity-settings-template.nix
│   │   │   ├── _btop-template.nix
│   │   │   ├── _cava-template.nix
│   │   │   ├── _dfiles-template.nix
│   │   │   ├── _fastfetch-template.nix
│   │   │   ├── _fnott-template.nix
│   │   │   ├── _foot-template.nix
│   │   │   ├── _fuzzel-template.nix
│   │   │   ├── _gtk-template.nix
│   │   │   ├── _mango-template.nix
│   │   │   ├── _nvim-template.nix
│   │   │   ├── _qtct-template.nix
│   │   │   ├── _quickshell-template.nix
│   │   │   ├── _qutebrowser-template.nix
│   │   │   ├── _rovr-config-template.nix
│   │   │   ├── _rovr-template.nix
│   │   │   ├── _swaylock-template.nix
│   │   │   ├── _vimb-config-template.nix
│   │   │   ├── _vimb-template.nix
│   │   │   ├── _vscode-template.nix
│   │   │   └── _zed-template.nix
│   │   └── terminal/
│   ├── home/
│   │   ├── apps/
│   │   │   ├── browser/
│   │   │   │   ├── firefox.nix
│   │   │   │   ├── qutebrowser.nix
│   │   │   │   └── vimb.nix
│   │   │   └── media/
│   │   │       ├── bookokrat.nix
│   │   │       ├── cliamp.nix
│   │   │       ├── easyeffects.nix
│   │   │       ├── mpv.nix
│   │   │       ├── rclone.nix
│   │   │       ├── rmpc.nix
│   │   │       ├── rmpd.nix
│   │   │       ├── spicetify.nix
│   │   │       ├── syncthing.nix
│   │   │       ├── thunderbird.nix
│   │   │       └── yt-x.nix
│   │   ├── cli/
│   │   │   ├── aria2.nix
│   │   │   ├── btop.nix
│   │   │   ├── cava.nix
│   │   │   ├── direnv.nix
│   │   │   └── rovr.nix
│   │   ├── desktop/
│   │   │   ├── dashq/
│   │   │   │   └── default.nix
│   │   │   ├── dux-files.nix
│   │   │   ├── fnott.nix
│   │   │   ├── fuzzel.nix
│   │   │   ├── wallpaper.nix
│   │   │   └── xdg.nix
│   │   ├── dev/
│   │   │   ├── antigravity.nix
│   │   │   ├── fastfetch.nix
│   │   │   ├── foot.nix
│   │   │   ├── forgejo-notifier.nix
│   │   │   ├── git.nix
│   │   │   ├── nvim/
│   │   │   ├── shells.nix
│   │   │   ├── terminal.nix
│   │   │   └── zed.nix
│   │   ├── matugen/
│   │   │   └── default.nix
│   │   ├── security/
│   │   │   ├── agenix.nix
│   │   │   └── keepassxc.nix
│   │   └── settings.nix
│   ├── nixos/
│   │   ├── _mango/
│   │   │   ├── swaylock/
│   │   │   └── theme.nix
│   │   ├── core/
│   │   ├── desktop/
│   │   ├── hardware/
│   │   └── services/
│   └── packages/
│       ├── komelia.nix
│       ├── mango-scripts/
│       ├── rmpd.nix
│       ├── rovr.nix
│       └── zed-backup.nix
└── secrets/
```

### Import Boundaries

The flake uses `import-tree` to automatically traverse directory structures while keeping host definitions strict:

- `flake-modules/` contains flake-parts configuration files (such as host definitions, overlays, and devshells).
- `modules/core/` houses typed global module options (`systemSettings`).
- `modules/data/` contains reusable data, templates, browser policies, and Mango configuration sections.
- `modules/nixos/` contains system-level configuration files (kernel, hardware profiles, desktop environments, systemd services).
- `modules/home/` houses per-user Home Manager configurations.
- `modules/packages/` contains standalone package definitions and custom script wrappers.
- `hosts/` contains per-machine hardware files and host definitions.

### Dynamic Theming

Dynamic theming is handled via **Matugen** (`modules/home/matugen/default.nix`) and orchestrated by the `set-theme` and `waytrogen-hook` scripts in `modules/home/desktop/wallpaper.nix`:

- **Wallpaper & Color Extraction**: Selecting a wallpaper in Waytrogen (`Super+W`) or running `set-theme` applies video wallpapers via **gSlapper** (extracting a frame with `ffmpegthumbnailer` for Matugen) or static wallpapers via **awww**, then runs Matugen in `dark` or `light` mode.
- **GTK3 & GTK4 & Icons**: Matugen updates GTK CSS (`~/.config/gtk-3.0/gtk.css` and `gtk-4.0/gtk.css`), `set-theme` updates GNOME `accent-color` / `color-scheme` via `gsettings`, dynamically links **Papirus-Dark** folder icons to match the extracted accent hue, and restarts `thunar --daemon`.
- **Qt5 & Qt6**: Handled through `qt5ct`/`qt6ct` using the `Fusion` style engine and Matugen-generated color palettes.
- **Compositor & Shell**: Reloads `foot-server.service` and runs `mmsg dispatch reload_config` so Mango borders, DashQ, Fuzzel, Fnott, and Swaylock reflect the new palette immediately.
- **Browsers, Editors & CLI**: Regenerates themes for Qutebrowser, Vimb, Neovim, Zed, Antigravity IDE / VS Code, Fastfetch, Btop, Cava, and Rovr.

### Overlays

Overlays are exposed from `flake-modules/overlays.nix` and declared on the flake outputs. Hosts consume them by referencing `self.overlays.default` and external flake overlays.

### Mango Configuration

Mango (`mangowm`) is configured declaratively using modular configuration sections under `modules/data/mango/`:

- `animations.nix`: Dynamic tag switch and window animation settings.
- `binds.nix`: Application shortcuts, layout switches, DashQ IPC popups, dynamic workspaces, and media keys.
- `monitors.nix`: Screen resolution, refresh rates, and scale configuration.
- `rules.nix`: Window rules and floating/tiling behaviors.
- `settings.nix`: General compositor styling, gaps, borders, cursor options, and environment variables.

## Settings

System-wide settings are declared in:

```text
modules/core/settings.nix
```

The main user-facing values include:

- Username and Git identity
- Desktop (`mango`) and bar (`dashq`) selection
- Terminal (`foot`, `kitty`) and editor (`neovim`, `zed`, `antigravity`)
- Browser (`firefox`, `qutebrowser`, `vimb`, `helium`) and file managers (`thunar`/`dux-files`, `rovr`/`lf`)
- Shell (`fish`, `zsh`, `bash`)
- GPU driver (`intel`, `amdgpu`, `nvidia`)
- Hostname, keyboard layout, 24-hour clock preference, and gaming support

Host-specific overrides are kept in the host modules. For example, the laptop selects Intel graphics while the desktop selects AMD graphics.

Home Manager receives a translated per-user interface called `homeSettings` (`modules/home/settings.nix`). This makes the Home Manager modules reusable for additional users without duplicating module lists.

<p align="right">
  <a href="#top">
    <img src="https://img.shields.io/badge/↑_Back_to_Top-363a4f?style=flat-square" alt="Back to top" />
  </a>
</p>

## Installation

This configuration assumes that NixOS has already been installed on the target machine.

### 1. Clone the repository

```bash
git clone https://codeberg.org/annmaro/nixri.git ~/nixri
cd ~/nixri
```

### 2. Inspect available systems

```bash
nix flake show
```

The current configurations are:

```text
nixosConfigurations.laptop
nixosConfigurations.desktop
```

### 3. Check host hardware

The laptop hardware configuration contains generated filesystem and device information. For another machine, generate a new hardware configuration and replace the appropriate file:

```bash
sudo nixos-generate-config --show-hardware-config > hosts/<host>/hardware-configuration.nix
```

Review the generated file before rebuilding, especially filesystem UUIDs, mount points, and boot settings.

### 4. Configure the host

Edit the relevant host module:

```text
hosts/laptop/default.nix
hosts/desktop/default.nix
```

Use `modules/core/settings.nix` for shared defaults and host modules for hardware-specific overrides.

### 5. Rebuild

For the laptop:

```bash
sudo nixos-rebuild switch --flake .#laptop
```

For the desktop:

```bash
sudo nixos-rebuild switch --flake .#desktop
```

After installation, you can rebuild with `nh`. Do set the correct directory in the `/modules/nixos/core/nh.nix`.

```bash
nhu
```

<p align="right">
  <a href="#top">
    <img src="https://img.shields.io/badge/↑_Back_to_Top-363a4f?style=flat-square" alt="Back to top" />
  </a>
</p>

## Secrets

Encrypted Agenix files are stored under:

```text
secrets/
```

The Home Manager Agenix module expects the local identity at:

```text
~/.config/agenix/key.txt
```

Do not add plaintext secrets to the repository. Before rebuilding a new machine, make sure the appropriate Agenix identity is available and that the encrypted files are configured for the required recipient keys.

## Validation

Parse and inspect the flake:

```bash
nix flake show
```

Run the complete flake checks:

```bash
nix flake check --accept-flake-config
```

## Rollbacks

List NixOS generations:

```bash
list-gens
```

Boot into an older generation from the boot menu, or switch to a selected generation with the appropriate NixOS generation command for your system.

## Keybindings

The Mango keybindings are maintained as Nix attributes in:

```text
modules/data/mango/binds.nix
```

Press `Super+Ctrl+K` to open the `fuzzel-keybinds` cheatsheet viewer.

## License

This project is licensed under the MIT License. See the [LICENSE.md](./LICENSE.md) file for details.

## Credits

| Credit                                                        | Reason                       |
| ------------------------------------------------------------- | ---------------------------- |
| [BW20-dots](https://codeberg.org/BW20/dots)                 | Matugen & dynamic theming architecture (GTK CSS live reload, QtCT Fusion palette, and browser theming) |
| [Sly-Harvey NixOS](https://github.com/Sly-Harvey/NixOS)       | NixOS inspiration            |
| [Vimjoyer](https://www.youtube.com/@vimjoyer)                 | NixOS tutorials              |
| [anotherhadi-nixy](https://github.com/anotherhadi/nixy)       | Neovim config                |                       |


<p align="right">
  <a href="#top">
    <img src="https://img.shields.io/badge/↑_Back_to_Top-363a4f?style=flat-square" alt="Back to top" />
  </a>
</p>
