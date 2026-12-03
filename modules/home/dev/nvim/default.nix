{
  config,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    inputs.nvf.homeModules.default
  ];

  programs.nvf = {
    enable = config.homeSettings.editor == "neovim";

    settings = {
      imports = [
        ./_dashboard.nix
        ./_options.nix
        ./_keymaps.nix
        ./_languages.nix
        ./_mini.nix
        ./_picker.nix
        ./_snacks.nix
        ./_utils.nix
      ];

      vim = {
        theme.enable = false;

        # Use nixpkgs' avante-nvim (built with aws-lc) because nvf's pinned
        # avante-nvim-lib lacks aws-lc in buildInputs under AWS_LC_SYS_USE_SYSTEM=1.
        pluginOverrides.avante-nvim = pkgs.vimPlugins.avante-nvim.overrideAttrs {
          pname = "avante-nvim";
        };

        assistant = {
          avante-nvim = {
            enable = true;
            setupOpts = {
              provider = "gemini";
              auto_suggestions_provider = "gemini";
              providers = {
                gemini = {
                  __inherited_from = "openai";
                  endpoint = "https://generativelanguage.googleapis.com/v1beta/openai/";
                  model = "gemini-3.1-pro-preview";
                  api_key_name = "GEMINI_API_KEY";
                  timeout = 30000;
                };
                copilot = {
                  model = "gpt-4o";
                };
              };
            };
          };

          copilot.enable = true;
        };

        extraPackages = with pkgs; [
          fd
          ripgrep
          nixd
          nixfmt
          rust-analyzer
          rustfmt
          clippy
          pyright
          ruff
        ];

        extraPlugins = with pkgs.vimPlugins; {
          indent-blankline-nvim.package = indent-blankline-nvim;
        };

        luaConfigRC = {
          editor = ''
            local megaLoggingLua = "${pkgs.luajitPackages.mega-logging}/share/lua/5.1"
            local megaCmdparseLua = "${pkgs.luajitPackages.mega-cmdparse}/share/lua/5.1"
            package.path = package.path
              .. ";" .. megaLoggingLua .. "/?.lua;" .. megaLoggingLua .. "/?/init.lua"
              .. ";" .. megaCmdparseLua .. "/?.lua;" .. megaCmdparseLua .. "/?/init.lua"
          '';

          extraLuaConfig = ''
            require("ibl").setup({
              indent = { char = "│", highlight = "LineNr" },
              scope = { enabled = false },
              exclude = { filetypes = { "dashboard" } },
            })

            local function applyMatugenHighlights()
              local ok, colors = pcall(require, "matugen-colors")
              if not ok then return end

              local function hex(color)
                return color:sub(1, 1) == "#" and color or "#" .. color
              end

              local surface = hex(colors.surface)
              local on_surface = hex(colors.on_surface)
              local primary = hex(colors.primary)
              local on_primary = hex(colors.on_primary)
              local secondary = hex(colors.secondary)
              local tertiary = hex(colors.tertiary)
              local error = hex(colors.error)

              local highlights = {
                Normal = { fg = on_surface, bg = surface },
                NormalNC = { fg = on_surface, bg = surface },
                NormalFloat = { fg = on_surface, bg = surface },
                FloatBorder = { fg = secondary, bg = surface },
                LineNr = { fg = secondary },
                CursorLineNr = { fg = primary, bold = true },
                Visual = { fg = on_surface, bg = secondary },
                Search = { fg = on_surface, bg = secondary },
                IncSearch = { fg = on_primary, bg = primary },
                Pmenu = { fg = on_surface, bg = surface },
                PmenuSel = { fg = on_primary, bg = primary },
                StatusLine = { fg = on_surface, bg = surface },
                StatusLineNC = { fg = secondary, bg = surface },
                Title = { fg = primary, bold = true },
                Directory = { fg = primary },
                Statement = { fg = primary },
                Keyword = { fg = primary },
                Function = { fg = secondary },
                Type = { fg = tertiary },
                Constant = { fg = tertiary },
                String = { fg = secondary },
                Number = { fg = tertiary },
                Boolean = { fg = tertiary },
                DiagnosticError = { fg = error },
                DiagnosticWarn = { fg = tertiary },
                DiagnosticInfo = { fg = secondary },
                DiagnosticHint = { fg = primary },

                -- Dashboard
                DashboardHeader = { fg = primary, bold = true },
                DashboardFooter = { fg = tertiary, italic = true },
                DashboardDesc = { fg = on_surface },
                DashboardKey = { fg = tertiary, bold = true },
                DashboardIcon = { fg = secondary },
                DashboardShortCut = { fg = tertiary },
                DashboardProjectTitle = { fg = primary, bold = true },
                DashboardProjectTitleIcon = { fg = primary },
                DashboardProjectIcon = { fg = secondary },
                DashboardMruTitle = { fg = primary, bold = true },
                DashboardMruIcon = { fg = primary },
                DashboardFiles = { fg = on_surface },
                DashboardShortCutIcon = { fg = secondary },
              }

              for group, style in pairs(highlights) do
                vim.api.nvim_set_hl(0, group, style)
              end
            end

            vim.api.nvim_create_autocmd("ColorScheme", { callback = applyMatugenHighlights })
            applyMatugenHighlights()

            vim.api.nvim_create_autocmd("FileType", {
              pattern = { "markdown", "text" },
              callback = function()
                vim.opt_local.wrap = true
                vim.opt_local.linebreak = true
                vim.opt_local.breakindent = true
              end,
            })
          '';
        };
      };
    };
  };
}
