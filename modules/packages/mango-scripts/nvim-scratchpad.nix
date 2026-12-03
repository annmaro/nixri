{ pkgs, ... }:

pkgs.writeShellScriptBin "nvim-scratchpad" ''
  scratch_dir="''${XDG_DATA_HOME:-$HOME/.local/share}"
  mkdir -p "$scratch_dir"
  exec footclient --app-id=nvim-scratchpad -e nvim \
    -c "set noswapfile" \
    -c "autocmd InsertLeave,FocusLost,BufLeave <buffer> silent! write" \
    "$scratch_dir/scratchpad.md"
''
