{ inputs, ... }:

{
  flake.overlays.default = final: prev: {
    google-antigravity-no-fhs =
      inputs.antigravity-nix.packages.${final.stdenv.hostPlatform.system}.google-antigravity-no-fhs;
    google-antigravity-ide-no-fhs =
      inputs.antigravity-nix.packages.${final.stdenv.hostPlatform.system}.google-antigravity-ide-no-fhs;

    stable = import inputs.nixpkgs-stable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };

    helium = final.symlinkJoin {
      name = "helium-wrapped";
      paths = [ prev.helium ];
      buildInputs = [ final.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/helium \
          --add-flags "--ozone-platform-hint=auto"
      '';
    };

    cliamp = (inputs.cliamp.packages.${final.stdenv.hostPlatform.system}.default).overrideAttrs (_old: {
      vendorHash = "sha256-pjIjLm8pnegxk5+FI9zElYKf7AHitSrc4AKMD67kOwQ=";
    });

    komelia = final.callPackage ../modules/packages/komelia.nix { };

    rovr = final.callPackage ../modules/packages/rovr.nix { };

    screen-record = final.callPackage ../modules/packages/mango-scripts/screen-record.nix { };

    yt-x = (inputs.yt-x.packages.${final.stdenv.hostPlatform.system}.default).overrideAttrs (_old: {
      installPhase = ''
        runHook preInstall

        install -Dm755 yt-x -t $out/bin
        wrapProgram $out/bin/yt-x \
          --set SHELL ${final.bash}/bin/bash \
          --prefix PATH : ${
            final.lib.makeBinPath [
              final.yt-dlp
              final.jq
              final.fzf
              final.ffmpeg
              final.gum
              final.chafa
            ]
          } \
          --suffix PATH : ${
            final.lib.makeBinPath [
              final.mpv
            ]
          }

        runHook postInstall
      '';
    });
  };
}
