{
  lib,
  stdenv,
  fetchurl,
  unzip,
  autoPatchelfHook,
  zlib,
}:

stdenv.mkDerivation rec {
  pname = "rovr";
  version = "0.10.3";

  src = fetchurl {
    url = "https://github.com/NSPC911/rovr/releases/download/v${version}/rovr-linux-x64-nuitka.zip";
    hash = "sha256-mQUnE0AaLnNKfPqZd7b16s6wmH6IynHTapRPV7ddP7U=";
  };

  nativeBuildInputs = [
    unzip
    autoPatchelfHook
  ];

  buildInputs = [
    zlib
    stdenv.cc.cc.lib
  ];

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/lib/rovr
    cp -r * $out/lib/rovr/
    ln -s $out/lib/rovr/rovr $out/bin/rovr

    runHook postInstall
  '';

  meta = {
    description = "A stylish, batteries-included terminal file manager";
    homepage = "https://github.com/NSPC911/rovr";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "rovr";
  };
}
