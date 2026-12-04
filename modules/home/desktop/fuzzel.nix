{ config, pkgs, lib, ... }:

let
  homeDir = config.home.homeDirectory;

  categoryIcons = {
    Launch = "󱓞";
    Windows = "󰍹";
    Layout = "󰕰";
    System = "󰒓";
    Media = "󰝚";
    Neovim = "";
  };

  padRight = width: str:
    let
      len = builtins.stringLength str;
    in
    if len >= width then str
    else str + builtins.concatStringsSep "" (builtins.genList (_: " ") (width - len));

  binds = [
    # Apps & Launch
    { key = "Mod + Return"; desc = "Open Foot terminal"; cat = "Launch"; subcat = "Terminal"; }
    { key = "Mod + T"; desc = "Open Foot terminal"; cat = "Launch"; subcat = "Terminal"; }
    { key = "Mod + Space"; desc = "Open Application Launcher"; cat = "Launch"; subcat = "Apps"; }
    { key = "Mod + D"; desc = "Open Thunar file manager"; cat = "Launch"; subcat = "Apps"; }
    { key = "Mod + Alt + E"; desc = "Open Thunar file manager"; cat = "Launch"; subcat = "Apps"; }
    { key = "Mod + F"; desc = "Open Firefox browser"; cat = "Launch"; subcat = "Apps"; }
    { key = "Mod + Ctrl + T"; desc = "Open Tor Browser"; cat = "Launch"; subcat = "Apps"; }
    { key = "Mod + C"; desc = "Open Neovim (Terminal)"; cat = "Launch"; subcat = "Editor"; }
    { key = "Mod + O"; desc = "Toggle Neovim Scratchpad"; cat = "Launch"; subcat = "Editor"; }
    { key = "Mod + Shift + C"; desc = "Open Zed Editor"; cat = "Launch"; subcat = "Editor"; }
    { key = "Mod + A"; desc = "Open Antigravity Base App"; cat = "Launch"; subcat = "AI"; }
    { key = "Mod + Ctrl + A"; desc = "Open Antigravity IDE"; cat = "Launch"; subcat = "AI"; }
    { key = "Mod + Shift + B"; desc = "Open Btop System Monitor"; cat = "Launch"; subcat = "System"; }
    { key = "Mod + Shift + Q"; desc = "Reload dashq (Quickshell)"; cat = "Launch"; subcat = "System"; }
    { key = "Mod + Ctrl + K"; desc = "Toggle Keybindings Cheat Sheet"; cat = "Launch"; subcat = "Hints"; }
    { key = "Mod + W"; desc = "Open Waytrogen Wallpaper Picker"; cat = "Launch"; subcat = "Theming"; }
    { key = "Mod + F9"; desc = "Toggle Night Mode"; cat = "Launch"; subcat = "Theming"; }
    { key = "Mod + BackSpace"; desc = "Dismiss active notification (fnott)"; cat = "System"; subcat = "Notify"; }
    { key = "Mod + Shift + BackSpace"; desc = "Dismiss all notifications (fnott)"; cat = "System"; subcat = "Notify"; }
    { key = "Mod + Alt + N"; desc = "Show notification actions (fnott)"; cat = "System"; subcat = "Notify"; }

    # Windows
    { key = "Mod + Q"; desc = "Close focused window"; cat = "Windows"; subcat = "Actions"; }
    { key = "Mod + Shift + V"; desc = "Toggle floating state"; cat = "Windows"; subcat = "Layout"; }
    { key = "Mod + Shift + M"; desc = "Toggle window width preset (full/half)"; cat = "Windows"; subcat = "Size"; }
    { key = "Mod + Shift + N"; desc = "Toggle maximize screen overlay"; cat = "Windows"; subcat = "Size"; }
    { key = "Mod + Shift + H"; desc = "Swap window left"; cat = "Windows"; subcat = "Swap"; }
    { key = "Mod + Shift + L"; desc = "Swap window right"; cat = "Windows"; subcat = "Swap"; }
    { key = "Mod + Shift + J"; desc = "Swap window down"; cat = "Windows"; subcat = "Swap"; }
    { key = "Mod + Shift + K"; desc = "Swap window up"; cat = "Windows"; subcat = "Swap"; }
    { key = "Mod + Alt + Left"; desc = "Resize window width -50px"; cat = "Windows"; subcat = "Resize"; }
    { key = "Mod + Alt + Right"; desc = "Resize window width +50px"; cat = "Windows"; subcat = "Resize"; }
    { key = "Mod + Alt + Up"; desc = "Resize window height -50px"; cat = "Windows"; subcat = "Resize"; }
    { key = "Mod + Alt + Down"; desc = "Resize window height +50px"; cat = "Windows"; subcat = "Resize"; }
    { key = "Mod + Ctrl + Left"; desc = "Move floating window left 50px"; cat = "Windows"; subcat = "Move"; }
    { key = "Mod + Ctrl + Right"; desc = "Move floating window right 50px"; cat = "Windows"; subcat = "Move"; }
    { key = "Mod + Ctrl + Up"; desc = "Move floating window up 50px"; cat = "Windows"; subcat = "Move"; }
    { key = "Mod + Ctrl + Down"; desc = "Move floating window down 50px"; cat = "Windows"; subcat = "Move"; }
    { key = "Mod + Left Click"; desc = "Move floating window (drag)"; cat = "Windows"; subcat = "Mouse"; }
    { key = "Mod + Right Click"; desc = "Resize floating window (drag)"; cat = "Windows"; subcat = "Mouse"; }

    # Navigation / Layout
    { key = "Mod + N"; desc = "Switch next layout"; cat = "Layout"; subcat = "Layouts"; }
    { key = "Mod + S"; desc = "Set scroller layout"; cat = "Layout"; subcat = "Layouts"; }
    { key = "Mod + Alt + T"; desc = "Set tile layout"; cat = "Layout"; subcat = "Layouts"; }
    { key = "Mod + M"; desc = "Set monocle layout"; cat = "Layout"; subcat = "Layouts"; }
    { key = "Mod + Tab"; desc = "Toggle overview"; cat = "Layout"; subcat = "Modes"; }
    { key = "Mod + Shift + Tab"; desc = "Toggle overview mode 1"; cat = "Layout"; subcat = "Modes"; }
    { key = "Alt + Tab"; desc = "Toggle jump mode"; cat = "Layout"; subcat = "Modes"; }
    { key = "Alt + `"; desc = "Next window (switcher)"; cat = "Layout"; subcat = "Switcher"; }
    { key = "Alt + Shift + `"; desc = "Previous window (switcher)"; cat = "Layout"; subcat = "Switcher"; }
    { key = "Mod + Alt + `"; desc = "Next window across all tags"; cat = "Layout"; subcat = "Switcher"; }
    { key = "Mod + Alt + Shift + `"; desc = "Previous window across all tags"; cat = "Layout"; subcat = "Switcher"; }
    { key = "Mod + Alt + J"; desc = "Next window (overcircle)"; cat = "Layout"; subcat = "Overcircle"; }
    { key = "Mod + Alt + Shift + J"; desc = "Previous window (overcircle)"; cat = "Layout"; subcat = "Overcircle"; }
    { key = "Mod + Ctrl + J"; desc = "Next window current tag (overcircle)"; cat = "Layout"; subcat = "Overcircle"; }
    { key = "Mod + Ctrl + Shift + J"; desc = "Previous window current tag (overcircle)"; cat = "Layout"; subcat = "Overcircle"; }
    { key = "Mod + Left / ["; desc = "View workspace left"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Right / ]"; desc = "View workspace right"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Up"; desc = "View workspace up"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Down"; desc = "View workspace down"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Shift + Left / ["; desc = "Move window to workspace left"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Shift + Right / ]"; desc = "Move window to workspace right"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Shift + Up"; desc = "Move window to workspace up"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Shift + Down"; desc = "Move window to workspace down"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + H"; desc = "Focus column left"; cat = "Layout"; subcat = "Focus"; }
    { key = "Mod + L"; desc = "Focus column right"; cat = "Layout"; subcat = "Focus"; }
    { key = "Mod + K"; desc = "Focus window up"; cat = "Layout"; subcat = "Focus"; }
    { key = "Mod + J"; desc = "Focus window down"; cat = "Layout"; subcat = "Focus"; }
    { key = "Mod + 1 .. 9"; desc = "Switch to workspace 1 through 9"; cat = "Layout"; subcat = "Workspaces"; }
    { key = "Mod + Shift + 1 .. 9"; desc = "Move window to workspace 1..9"; cat = "Layout"; subcat = "Workspaces"; }

    # System
    { key = "Mod + Shift + E"; desc = "Toggle Logout Menu (fuzzel)"; cat = "System"; subcat = "Session"; }
    { key = "Mod + Ctrl + L"; desc = "Lock screen (Swaylock)"; cat = "System"; subcat = "Session"; }
    { key = "Mod + R"; desc = "Reload compositor config"; cat = "System"; subcat = "Config"; }
    { key = "Mod + Shift + S"; desc = "Capture interactive area selection"; cat = "System"; subcat = "Screenshot"; }
    { key = "Mod + Shift + R"; desc = "Start screen recording"; cat = "System"; subcat = "Recording"; }
    { key = "Mod + Escape"; desc = "Stop screen recording"; cat = "System"; subcat = "Recording"; }
    { key = "Mod + Alt + W"; desc = "Toggle Weather popup (dashq)"; cat = "System"; subcat = "Bar"; }
    { key = "Mod + Alt + C"; desc = "Toggle Clock popup (dashq)"; cat = "System"; subcat = "Bar"; }
    { key = "Mod + Alt + M"; desc = "Toggle Music popup (dashq)"; cat = "System"; subcat = "Bar"; }
    { key = "Mod + Alt + D"; desc = "Toggle Control Center popup (dashq)"; cat = "System"; subcat = "Bar"; }

    # Media & Audio
    { key = "XF86AudioRaiseVolume"; desc = "Increase volume 5%"; cat = "Media"; subcat = "Volume"; }
    { key = "XF86AudioLowerVolume"; desc = "Decrease volume 5%"; cat = "Media"; subcat = "Volume"; }
    { key = "XF86AudioMute"; desc = "Toggle audio output mute"; cat = "Media"; subcat = "Volume"; }
    { key = "XF86AudioPlay"; desc = "Play / Pause current media track"; cat = "Media"; subcat = "Playback"; }
    { key = "XF86AudioNext"; desc = "Next track"; cat = "Media"; subcat = "Playback"; }
    { key = "XF86AudioPrev"; desc = "Previous track"; cat = "Media"; subcat = "Playback"; }
    { key = "XF86MonBrightnessUp"; desc = "Increase screen brightness 5%"; cat = "Media"; subcat = "Brightness"; }
    { key = "XF86MonBrightnessDown"; desc = "Decrease screen brightness 5%"; cat = "Media"; subcat = "Brightness"; }

    # Neovim - Explorer & Windows
    { key = "Space + e"; desc = "Toggle File Explorer"; cat = "Neovim"; subcat = "Explorer"; }
    { key = "Ctrl + h"; desc = "Focus left window (e.g. Explorer)"; cat = "Neovim"; subcat = "Window"; }
    { key = "Ctrl + j"; desc = "Focus bottom window"; cat = "Neovim"; subcat = "Window"; }
    { key = "Ctrl + k"; desc = "Focus top window"; cat = "Neovim"; subcat = "Window"; }
    { key = "Ctrl + l"; desc = "Focus right window (Editor)"; cat = "Neovim"; subcat = "Window"; }

    # Neovim - Quick Actions & Motion
    { key = "Space + w"; desc = "Save file"; cat = "Neovim"; subcat = "Actions"; }
    { key = "Ctrl + s"; desc = "Save file (Normal / Insert / Visual)"; cat = "Neovim"; subcat = "Actions"; }
    { key = "Space + q"; desc = "Quit window"; cat = "Neovim"; subcat = "Actions"; }
    { key = "Ctrl + c"; desc = "Leave insert mode"; cat = "Neovim"; subcat = "Edit"; }
    { key = "Ctrl + Tab"; desc = "Next buffer"; cat = "Neovim"; subcat = "Buffers"; }
    { key = "s"; desc = "Jump2d (single char)"; cat = "Neovim"; subcat = "Motion"; }
    { key = "Ctrl + d / u"; desc = "Scroll half-page and center"; cat = "Neovim"; subcat = "Motion"; }
    { key = "> / <"; desc = "Indent / Dedent and keep selection"; cat = "Neovim"; subcat = "Edit"; }
    { key = "Space + !"; desc = "Insert or run shell command"; cat = "Neovim"; subcat = "Shell"; }

    # Neovim - Find & Search (Snacks Picker)
    { key = "Space + Space"; desc = "Smart Find Files"; cat = "Neovim"; subcat = "Find"; }
    { key = "Space + f f"; desc = "Find Files"; cat = "Neovim"; subcat = "Find"; }
    { key = "Space + f b"; desc = "Find Buffers"; cat = "Neovim"; subcat = "Find"; }
    { key = "Space + f p"; desc = "Find Projects"; cat = "Neovim"; subcat = "Find"; }
    { key = "Space + f r"; desc = "Recent Files"; cat = "Neovim"; subcat = "Find"; }
    { key = "Space + f :"; desc = "Command History"; cat = "Neovim"; subcat = "Find"; }
    { key = "Space + f n"; desc = "Notification History"; cat = "Neovim"; subcat = "Find"; }
    { key = "Space + /"; desc = "Search Buffer Lines"; cat = "Neovim"; subcat = "Search"; }
    { key = "Space + s g"; desc = "Grep in Workspace"; cat = "Neovim"; subcat = "Search"; }
    { key = "Space + s t"; desc = "Search Todos"; cat = "Neovim"; subcat = "Search"; }
    { key = "Space + s w"; desc = "Grep Word / Visual Selection"; cat = "Neovim"; subcat = "Search"; }
    { key = "Space + s r"; desc = "Clear Search Highlight"; cat = "Neovim"; subcat = "Search"; }

    # Neovim - LSP & Diagnostics
    { key = "g d"; desc = "Goto Definition"; cat = "Neovim"; subcat = "LSP"; }
    { key = "g D"; desc = "Goto Declaration"; cat = "Neovim"; subcat = "LSP"; }
    { key = "g r"; desc = "LSP References"; cat = "Neovim"; subcat = "LSP"; }
    { key = "g I"; desc = "Goto Implementation"; cat = "Neovim"; subcat = "LSP"; }
    { key = "g y"; desc = "Goto Type Definition"; cat = "Neovim"; subcat = "LSP"; }
    { key = "Space + s s"; desc = "LSP Document Symbols"; cat = "Neovim"; subcat = "LSP"; }
    { key = "Space + s S"; desc = "LSP Workspace Symbols"; cat = "Neovim"; subcat = "LSP"; }
    { key = "Space + l f"; desc = "Format file"; cat = "Neovim"; subcat = "LSP"; }
    { key = "Space + c d"; desc = "Line diagnostics"; cat = "Neovim"; subcat = "Diagnos."; }
    { key = "[ d"; desc = "Previous diagnostic"; cat = "Neovim"; subcat = "Diagnos."; }
    { key = "] d"; desc = "Next diagnostic"; cat = "Neovim"; subcat = "Diagnos."; }
    { key = "Space + x t"; desc = "Todo (Trouble)"; cat = "Neovim"; subcat = "Diagnos."; }

    # Neovim - Terminal & Avante AI
    { key = "Space + t t"; desc = "Toggle terminal"; cat = "Neovim"; subcat = "Terminal"; }
    { key = "Space + t f"; desc = "Toggle floating terminal"; cat = "Neovim"; subcat = "Terminal"; }
    { key = "Space + t g"; desc = "Open Lazygit"; cat = "Neovim"; subcat = "Terminal"; }
    { key = "Space + a a"; desc = "Avante Ask"; cat = "Neovim"; subcat = "Avante"; }
    { key = "Space + a f"; desc = "Avante Focus"; cat = "Neovim"; subcat = "Avante"; }
    { key = "Space + a g"; desc = "Switch Avante to Gemini"; cat = "Neovim"; subcat = "Avante"; }
    { key = "Space + a c"; desc = "Switch Avante to Copilot"; cat = "Neovim"; subcat = "Avante"; }

    # Neovim - UI Toggles
    { key = "Space + u w"; desc = "Toggle word wrapping"; cat = "Neovim"; subcat = "UI"; }
    { key = "Space + u l"; desc = "Toggle linebreak"; cat = "Neovim"; subcat = "UI"; }
    { key = "Space + u s"; desc = "Toggle spell check"; cat = "Neovim"; subcat = "UI"; }
    { key = "Space + u c"; desc = "Toggle cursorline"; cat = "Neovim"; subcat = "UI"; }
    { key = "Space + u n"; desc = "Toggle line numbers"; cat = "Neovim"; subcat = "UI"; }
    { key = "Space + u r"; desc = "Toggle relative line numbers"; cat = "Neovim"; subcat = "UI"; }
    { key = "Space + u t"; desc = "Show tabline"; cat = "Neovim"; subcat = "UI"; }
    { key = "Space + u T"; desc = "Hide tabline"; cat = "Neovim"; subcat = "UI"; }
  ];

  formatBind = b:
    let
      icon = categoryIcons.${b.cat} or "󰌌";
      scope = padRight 20 "${b.cat} · ${b.subcat}";
      key = padRight 22 b.key;
    in
    "${icon} ${scope} │ ${key} — ${b.desc}";

  keybindsFile = pkgs.writeText "fuzzel-keybinds.txt" (
    lib.concatMapStringsSep "\n" formatBind binds
  );

  fuzzelKeybinds = pkgs.writeShellApplication {
    name = "fuzzel-keybinds";
    runtimeInputs = [ pkgs.fuzzel ];
    text = ''
      fuzzel --dmenu \
        --prompt="󰌌  " \
        --placeholder="Search keybindings..." \
        --width=85 \
        --lines=18 \
        --no-icons \
        < "${keybindsFile}" >/dev/null || true
    '';
  };
  fuzzelLogoutConfig = pkgs.writeText "fuzzel-logout.ini" ''
    include=${homeDir}/.config/fuzzel/fuzzel.ini

    [main]
    icons-enabled=yes
    icon-theme=Papirus-Dark
  '';

  fuzzelLogout = pkgs.writeShellApplication {
    name = "fuzzel-logout";
    runtimeInputs = [ pkgs.fuzzel ];
    text = ''
      choice=$(
        printf '%b\n' \
          "Lock\0icon\x1fsystem-lock-screen" \
          "Logout\0icon\x1fsystem-log-out" \
          "Suspend\0icon\x1fsystem-suspend" \
          "Hibernate\0icon\x1fsystem-suspend-hibernate,system-hibernate" \
          "Reboot\0icon\x1fsystem-reboot" \
          "Shutdown\0icon\x1fsystem-shutdown" |
          fuzzel --dmenu \
            --config="${fuzzelLogoutConfig}" \
            --prompt="󰐥  " \
            --placeholder="Power menu..." \
            --lines=6 \
            --width=24
      ) || exit 0

      case "$choice" in
        Lock) exec dashq lock ;;
        Logout) exec mmsg dispatch quit ;;
        Suspend) exec systemctl suspend ;;
        Hibernate) exec systemctl hibernate ;;
        Reboot) exec systemctl reboot ;;
        Shutdown) exec systemctl poweroff ;;
      esac
    '';
  };
in
{
  home.packages = [ fuzzelKeybinds fuzzelLogout ];

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        include = "${homeDir}/.config/fuzzel/colors.ini";
        font = "JetBrainsMono Nerd Font:size=12";
        terminal = "footclient";
        prompt = "\"󰍉  \"";
        placeholder = "Search applications...";
        icons-enabled = "no";
        lines = 12;
        width = 35;
        horizontal-pad = 24;
        vertical-pad = 16;
        inner-pad = 10;
        layer = "overlay";
      };

      border = {
        width = 2;
        radius = 16;
      };

      dmenu = {
        exit-immediately-if-empty = "yes";
      };
    };
  };
}
