{ pkgs, terminal, ... }:

pkgs.writeShellApplication {
  name = "file-manager";

  # Nix will safely bundle Thunar and Rovr into the script's execution path
  runtimeInputs = with pkgs; [
    coreutils
    thunar
    rovr
  ];

  text = ''
    case "$1" in
      thunar)
        thunar
        ;;
      rovr|r)
        ${terminal} --class "fileManager" -e rovr
        ;;
      *)
        echo "Unknown file manager option: $1"
        exit 1
        ;;
    esac
  '';
}