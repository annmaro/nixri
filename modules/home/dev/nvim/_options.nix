{
  vim = {
    viAlias = false;
    vimAlias = true;
    lineNumberMode = "relNumber";
    syntaxHighlighting = true;
    options = {
      smartindent = true;
      shiftwidth = 2;
      tabstop = 2;
      softtabstop = 2;
      expandtab = true;
      signcolumn = "yes";
      updatetime = 250;
      completeopt = "menu,menuone,noselect";
      foldlevel = 99;
      foldcolumn = "auto:1";
      mousescroll = "ver:1,hor:1";
      fillchars = "eob:‿,fold: ,foldopen:▼,foldsep:⸽,foldclose:⏵";
      wrap = false;
      linebreak = true;
      breakindent = true;
    };
    clipboard = {
      enable = true;
      registers = "unnamedplus";
      providers.wl-copy.enable = true;
    };
  };
}
