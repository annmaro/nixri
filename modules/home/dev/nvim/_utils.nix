{ ... }:
{
  vim = {
    undoFile.enable = true;
    notes.todo-comments = {
      enable = true;
      mappings = {
        quickFix = null;
        trouble = null;
      };
    };

    autocomplete = {
      nvim-cmp = {
        enable = true;
        sources = {
          buffer = "[Buffer]";
          path = "[Path]";
        };
      };
    };

    snippets.luasnip.enable = true;

    ui = {
      noice.enable = true;
      colorizer.enable = true;
    };

    visuals = {
      rainbow-delimiters.enable = true;
    };
  };
}
