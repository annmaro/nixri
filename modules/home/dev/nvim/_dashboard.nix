{ pkgs, ... }:
{
  vim = {
    extraPlugins = with pkgs.vimPlugins; {
      dashboard-nvim = {
        package = dashboard-nvim;
        setup = ''
          require("dashboard").setup({
            theme = "doom",
            config = {
              header = {
                "",
                " ███╗   ██╗██╗██╗  ██╗██████╗ ██╗",
                " ████╗  ██║██║╚██╗██╔╝██╔══██╗██║",
                " ██╔██╗ ██║██║ ╚███╔╝ ██████╔╝██║",
                " ██║╚██╗██║██║ ██╔██╗ ██╔══██╗██║",
                " ██║ ╚████║██║██╔╝ ██╗██║  ██║██║",
                " ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝",
                "",
              },
              center = {
                {
                  icon = "   ",
                  icon_hl = "DashboardIcon",
                  desc = "Find File           ",
                  desc_hl = "DashboardDesc",
                  key = "f",
                  key_hl = "DashboardKey",
                  action = "lua Snacks.picker.files()",
                },
                {
                  icon = "   ",
                  icon_hl = "DashboardIcon",
                  desc = "Recent Files        ",
                  desc_hl = "DashboardDesc",
                  key = "r",
                  key_hl = "DashboardKey",
                  action = "lua Snacks.picker.recent()",
                },
                {
                  icon = "   ",
                  icon_hl = "DashboardIcon",
                  desc = "Live Grep           ",
                  desc_hl = "DashboardDesc",
                  key = "g",
                  key_hl = "DashboardKey",
                  action = "lua Snacks.picker.grep()",
                },
                {
                  icon = "   ",
                  icon_hl = "DashboardIcon",
                  desc = "File Explorer       ",
                  desc_hl = "DashboardDesc",
                  key = "e",
                  key_hl = "DashboardKey",
                  action = "lua Snacks.explorer()",
                },
                {
                  icon = "   ",
                  icon_hl = "DashboardIcon",
                  desc = "New File            ",
                  desc_hl = "DashboardDesc",
                  key = "n",
                  key_hl = "DashboardKey",
                  action = "ene | startinsert",
                },
                {
                  icon = "   ",
                  icon_hl = "DashboardIcon",
                  desc = "Quit                ",
                  desc_hl = "DashboardDesc",
                  key = "q",
                  key_hl = "DashboardKey",
                  action = "qa",
                },
              },
              footer = {
                "",
                "⚡ nixri • neovim",
              },
            },
          })
        '';
      };
    };
  };
}
