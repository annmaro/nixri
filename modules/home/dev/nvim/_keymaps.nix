{
  vim = {
    globals.mapleader = " ";
    globals.maplocalleader = " ";

    keymaps = [
      # Jump2d
      {
        key = "s";
        mode = "n";
        silent = true;
        action = "<cmd>lua MiniJump2d.start(MiniJump2d.builtin_opts.single_character)<cr>";
        desc = "Jump2d";
      }
      {
        key = "<C-tab>";
        mode = "n";
        silent = true;
        action = "<cmd>bnext<cr>";
        desc = "Next Buffer";
      }

      # Format
      {
        key = "<leader>lf";
        mode = "n";
        silent = true;
        action = "<cmd>lua require('conform').format({ async = true, lsp_format = 'fallback' })<cr>";
        desc = "Format file";
      }

      # Terminal & Lazygit
      {
        key = "<leader>tt";
        mode = "n";
        silent = true;
        action = "<cmd>lua Snacks.terminal.toggle()<cr>";
        desc = "Toggle terminal";
      }
      {
        key = "<leader>tf";
        mode = "n";
        silent = true;
        action = "<cmd>lua Snacks.terminal.toggle(nil, { style = 'float' })<cr>";
        desc = "Toggle terminal (float)";
      }
      {
        key = "<leader>tg";
        mode = "n";
        silent = true;
        action = "<cmd>lua Snacks.lazygit()<cr>";
        desc = "Lazygit";
      }

      # Avante AI
      {
        key = "<leader>aa";
        mode = [
          "n"
          "v"
        ];
        silent = true;
        action = "<cmd>AvanteAsk<CR>";
        desc = "Avante Ask";
      }
      {
        key = "<leader>af";
        mode = "n";
        silent = true;
        action = "<cmd>AvanteFocus<CR>";
        desc = "Avante Focus";
      }
      {
        key = "<leader>ag";
        mode = "n";
        silent = true;
        lua = true;
        action = ''
          function()
            require("avante").setup({ provider = "gemini" })
            vim.notify("Avante provider: Gemini")
          end
        '';
        desc = "Switch Avante to Gemini";
      }
      {
        key = "<leader>ac";
        mode = "n";
        silent = true;
        lua = true;
        action = ''
          function()
            require("avante").setup({ provider = "copilot" })
            vim.notify("Avante provider: Copilot")
          end
        '';
        desc = "Switch Avante to Copilot";
      }

      # Diagnostics
      {
        key = "<leader>cd";
        mode = "n";
        silent = true;
        lua = true;
        action = "vim.diagnostic.open_float";
        desc = "Line diagnostics";
      }
      {
        key = "[d";
        mode = "n";
        silent = true;
        lua = true;
        action = "vim.diagnostic.goto_prev";
        desc = "Previous diagnostic";
      }
      {
        key = "]d";
        mode = "n";
        silent = true;
        lua = true;
        action = "vim.diagnostic.goto_next";
        desc = "Next diagnostic";
      }

      # UI Toggles
      {
        key = "<leader>uw";
        mode = "n";
        silent = true;
        action = "<cmd>set wrap!<cr>";
        desc = "Toggle word wrapping";
      }
      {
        key = "<leader>ul";
        mode = "n";
        silent = true;
        action = "<cmd>set linebreak!<cr>";
        desc = "Toggle linebreak";
      }
      {
        key = "<leader>us";
        mode = "n";
        silent = true;
        action = "<cmd>set spell!<cr>";
        desc = "Toggle spell check";
      }
      {
        key = "<leader>uc";
        mode = "n";
        silent = true;
        action = "<cmd>set cursorline!<cr>";
        desc = "Toggle cursorline";
      }
      {
        key = "<leader>un";
        mode = "n";
        silent = true;
        action = "<cmd>set number!<cr>";
        desc = "Toggle line numbers";
      }
      {
        key = "<leader>ur";
        mode = "n";
        silent = true;
        action = "<cmd>set relativenumber!<cr>";
        desc = "Toggle relative line numbers";
      }
      {
        key = "<leader>ut";
        mode = "n";
        silent = true;
        action = "<cmd>set showtabline=2<cr>";
        desc = "Show tabline";
      }
      {
        key = "<leader>uT";
        mode = "n";
        silent = true;
        action = "<cmd>set showtabline=0<cr>";
        desc = "Hide tabline";
      }

      # Todos (Trouble)
      {
        key = "<leader>xt";
        mode = "n";
        silent = true;
        action = "<cmd>TodoTrouble<cr>";
        desc = "Todo (Trouble)";
      }

      # Shell command integration
      {
        key = "<leader>!";
        mode = "n";
        silent = true;
        lua = true;
        desc = "Insert command output";
        action = ''
          function()
            local cmd = vim.fn.input("Command: ")
            if cmd == "" then return end
            local lines = vim.fn.systemlist(cmd)
            while #lines > 0 and lines[#lines] == "" do
              table.remove(lines)
            end
            if #lines == 0 then return end
            vim.api.nvim_put(lines, "l", true, true)
          end
        '';
      }
      {
        key = "<leader>!";
        mode = "v";
        silent = true;
        lua = true;
        desc = "Run command with selection";
        action = ''
          function()
            local start_line = vim.fn.line("'<")
            local end_line = vim.fn.line("'>")
            local lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)
            local input_text = table.concat(lines, "\n")

            local cmd = vim.fn.input("$ ")
            if cmd == "" then return end

            local result = vim.fn.system({"bash", "-c", cmd}, input_text)
            local output = vim.split(result, "\n", { plain = true })
            if output[#output] == "" then table.remove(output) end
            if #output == 0 then return end

            vim.api.nvim_buf_set_lines(0, start_line - 1, end_line, false, output)
          end
        '';
      }

      # QOL Indent & Keep Selection
      {
        key = ">";
        mode = "v";
        silent = true;
        action = ">gv";
        desc = "Indent and keep selection";
      }
      {
        key = "<";
        mode = "v";
        silent = true;
        action = "<gv";
        desc = "Dedent and keep selection";
      }

      # Scroll and center
      {
        key = "<C-d>";
        mode = [
          "n"
          "v"
        ];
        silent = true;
        action = "<C-d>zz";
        desc = "Scroll down and center";
      }
      {
        key = "<C-u>";
        mode = [
          "n"
          "v"
        ];
        silent = true;
        action = "<C-u>zz";
        desc = "Scroll up and center";
      }

      # Window navigation
      {
        key = "<C-h>";
        mode = "n";
        silent = true;
        action = "<C-w>h";
        desc = "Move to left window";
      }
      {
        key = "<C-j>";
        mode = "n";
        silent = true;
        action = "<C-w>j";
        desc = "Move to bottom window";
      }
      {
        key = "<C-k>";
        mode = "n";
        silent = true;
        action = "<C-w>k";
        desc = "Move to top window";
      }
      {
        key = "<C-l>";
        mode = "n";
        silent = true;
        action = "<C-w>l";
        desc = "Move to right window";
      }

      # Quick actions
      {
        key = "<leader>w";
        mode = "n";
        silent = true;
        action = "<cmd>w<CR>";
        desc = "Save";
      }
      {
        key = "<leader>q";
        mode = "n";
        silent = true;
        action = "<cmd>q<CR>";
        desc = "Quit";
      }
      {
        key = "<C-s>";
        mode = [
          "n"
          "i"
          "v"
        ];
        silent = true;
        action = "<cmd>w<cr>";
        desc = "Save file";
      }

      {
        key = "<C-c>";
        mode = "i";
        silent = true;
        action = "<Esc>";
        desc = "Leave insert mode";
      }

      # Visual-line navigation for soft-wrapped text
      {
        key = "j";
        mode = [
          "n"
          "x"
        ];
        expr = true;
        silent = true;
        action = "v:count == 0 ? 'gj' : 'j'";
        desc = "Move down (visual line)";
      }
      {
        key = "k";
        mode = [
          "n"
          "x"
        ];
        expr = true;
        silent = true;
        action = "v:count == 0 ? 'gk' : 'k'";
        desc = "Move up (visual line)";
      }

      # Disable Arrow Keys in Normal Mode
      {
        key = "<Up>";
        mode = "n";
        silent = true;
        action = "<Nop>";
        desc = "Disable Up Arrow";
      }
      {
        key = "<Down>";
        mode = "n";
        silent = true;
        action = "<Nop>";
        desc = "Disable Down Arrow";
      }
      {
        key = "<Left>";
        mode = "n";
        silent = true;
        action = "<Nop>";
        desc = "Disable Left Arrow";
      }
      {
        key = "<Right>";
        mode = "n";
        silent = true;
        action = "<Nop>";
        desc = "Disable Right Arrow";
      }
    ];
  };
}
