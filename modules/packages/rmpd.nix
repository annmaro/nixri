{
  autoPatchelfHook,
  alsa-lib,
  chromaprint,
  dbus,
  fetchurl,
  gcc,
  glibc,
  stdenv,
}:

stdenv.mkDerivation rec {
  pname = "rmpd";
  version = "0.19.0";

  src = fetchurl {
    url = "https://github.com/M0Rf30/rmpd/releases/download/${version}/rmpd-${version}-x86_64-unknown-linux-gnu.tar.gz";
    sha256 = "sha256-z6p8xEng/t6xLQWN1cDNIHaxYkyRCL/TAmFD417PK5g=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [
    alsa-lib
    chromaprint
    gcc.cc.lib
    glibc
    dbus
  ];

  installPhase = ''
    mkdir -p $out/bin
    cp rmpd $out/bin/
    chmod +x $out/bin/rmpd
  '';
}
