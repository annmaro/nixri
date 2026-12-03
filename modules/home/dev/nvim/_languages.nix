{
  pkgs,
  ...
}:
{
  vim = {
    diagnostics = {
      enable = true;
      config = {
        signs = {
          text = {
            "vim.diagnostic.severity.Error" = " ";
            "vim.diagnostic.severity.Warn" = " ";
            "vim.diagnostic.severity.Hint" = " ";
            "vim.diagnostic.severity.Info" = " ";
          };
        };
        underline = true;
        update_in_insert = false;
        virtual_text = true;
      };
      nvim-lint = {
        enable = true;
      };
    };

    treesitter = {
      enable = true;
      autotagHtml = true;
      context.enable = false;
      highlight.enable = true;
      textobjects.enable = true;
      grammars = [
        pkgs.vimPlugins.nvim-treesitter.grammarPlugins.http
        pkgs.vimPlugins.nvim-treesitter.grammarPlugins.tsx
      ];
    };

    lsp = {
      enable = true;
      trouble.enable = true;
      lspSignature.enable = true;
      lspconfig.enable = true;
      formatOnSave = true;
      mappings.format = null;
      inlayHints.enable = true;
      otter-nvim = {
        enable = true;
        setupOpts = {
          buffers.set_filetype = true;
          lsp = {
            diagnostic_update_event = [
              "BufWritePost"
              "InsertLeave"
            ];
          };
        };
      };
      lspkind.enable = true;
      lspsaga = {
        enable = true;
        setupOpts = {
          ui = {
            code_action = "";
          };
          lightbulb = {
            sign = false;
            virtual_text = true;
          };
          symbol_in_winbar.enable = false;
        };
      };
    };

    languages = {
      enableExtraDiagnostics = true;
      enableFormat = true;
      enableTreesitter = true;

      nix = {
        enable = true;
        lsp.enable = true;
        lsp.servers = [ "nixd" ];
        format.enable = true;
        format.type = [ "nixfmt" ];
      };

      rust = {
        enable = true;
        lsp.enable = true;
        lsp.servers = [ "rust-analyzer" ];
        format.enable = true;
        format.type = [ "rustfmt" ];
      };

      python = {
        enable = true;
        lsp = {
          enable = true;
          servers = [ "pyright" ];
        };
      };

      markdown = {
        enable = true;
        extensions.render-markdown-nvim = {
          enable = true;
          setupOpts.render_modes = true;
        };
        extraDiagnostics.enable = false;
      };

      bash.enable = true;
      lua.enable = true;
      html.enable = true;
      css.enable = true;
    };

    formatter = {
      conform-nvim = {
        enable = true;
        setupOpts.format_after_save = null;
      };
    };
  };
}
