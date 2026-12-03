{ config, ... }:

let
  accent = "#d8a657";
  error = "#ea6962";
  success = "#a9b665";
  secondary = "#7daea3";
  muted = "#bdae93";
  info = "#89b482";
in
{
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      scan_timeout = 50;
      format = "$username$hostname$directory$git_branch$git_state$git_status$cmd_duration$python$nix_shell$character";
      directory = {
        truncate_to_repo = false;
        read_only = " ro";
        style = accent;
      };
      character = {
        success_symbol = "[❯](${accent})";
        error_symbol = "[❯](${error})";
        vimcmd_symbol = "[❮](${success})";
      };
      git_branch = {
        format = "[$branch]($style)";
        symbol = "git ";
        style = secondary;
      };
      git_status = {
        format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](${accent}) ($ahead_behind$stashed)]($style)";
        style = info;
      };
      cmd_duration = {
        format = "[$duration]($style) ";
        style = accent;
      };
      nix_shell = {
        symbol = "❄️ ";
        format = "[$symbol]($style)";
      };
      shell = {
        disabled = false;
        style = info;
        bash_indicator = "";
        powershell_indicator = "";
      };
      python = {
        format = "[$virtualenv]($style) ";
        style = muted;
        symbol = "py ";
      };
    };
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = config.homeSettings.shell == "fish";
    enableBashIntegration = config.homeSettings.shell == "bash";
    enableZshIntegration = config.homeSettings.shell == "zsh";
  };
}
