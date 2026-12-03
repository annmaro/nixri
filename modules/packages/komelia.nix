{
  lib,
  fetchurl,
  appimageTools,
  xwayland,
  xwayland-satellite,
  python3,
}:

let
  pname = "komelia";
  version = "0.20.0";

  src = fetchurl {
    name = "Komelia-${version}-linux-x64.AppImage";
    url = "https://github.com/Snd-R/Komelia/releases/download/${version}/Komelia-${version}-linux-x64.AppImage";
    hash = "sha256-iDEyIJ2kCDd1mYtoXMlAMWOuhaE0fB4Hgm3XxB82Usg=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
    postExtract = ''
      chmod -R u+w $out
      ${python3}/bin/python3 - << 'PYEOF'
import struct, zipfile, io, os

jar_path = os.path.join(os.environ["out"], "usr/lib/app/desktopApp-${version}.jar")
target_class = "snd/komelia/MainKt$MainAppContent$4$1$1$1.class"

def patch_class(data):
    magic, minor, major, cp_count = struct.unpack(">IHHH", data[:10])
    assert magic == 0xCAFEBABE
    offset = 10
    cp_entries = []
    idx = 1
    target_idx = None
    while idx < cp_count:
        tag = data[offset]
        start_offset = offset
        offset += 1
        if tag == 1:
            ln = struct.unpack(">H", data[offset:offset+2])[0]
            offset += 2
            val = data[offset:offset+ln]
            offset += ln
            if val == b"getF11-EK5gGoQ":
                target_idx = idx
                new_val = b"getF-EK5gGoQ"
                entry_bytes = bytes([1]) + struct.pack(">H", len(new_val)) + new_val
                cp_entries.append(entry_bytes)
            else:
                cp_entries.append(data[start_offset:offset])
        elif tag in (3, 4):
            offset += 4
            cp_entries.append(data[start_offset:offset])
        elif tag in (5, 6):
            offset += 8
            cp_entries.append(data[start_offset:offset])
            idx += 1
        elif tag in (7, 8, 16, 19, 20):
            offset += 2
            cp_entries.append(data[start_offset:offset])
        elif tag in (9, 10, 11, 12, 17, 18):
            offset += 4
            cp_entries.append(data[start_offset:offset])
        elif tag == 15:
            offset += 3
            cp_entries.append(data[start_offset:offset])
        else:
            raise ValueError(f"Unknown tag {tag}")
        idx += 1

    assert target_idx is not None, "getF11-EK5gGoQ not found!"
    return data[:10] + b"".join(cp_entries) + data[offset:]

with zipfile.ZipFile(jar_path, "r") as zin:
    out_buf = io.BytesIO()
    with zipfile.ZipFile(out_buf, "w", compression=zipfile.ZIP_DEFLATED) as zout:
        for item in zin.infolist():
            content = zin.read(item.filename)
            if item.filename == target_class:
                content = patch_class(content)
            zout.writestr(item, content)

with open(jar_path, "wb") as f:
    f.write(out_buf.getvalue())
print("Successfully patched Komelia desktopApp jar to use Key.F for fullscreen!")
PYEOF
    '';
  };
in
appimageTools.wrapAppImage {
  inherit pname version;
  contents = appimageContents;

  extraPkgs = pkgs: with pkgs; [
    # Graphical / GPU acceleration for Compose Multiplatform / Skia
    libGL
    libGLU
    vulkan-loader
    wayland
    libxkbcommon
    libx11
    libxcursor
    libxrandr
    libxi
    libxext
    libXxf86vm
    mesa

    # WebKitGTK / EPUB webview
    webkitgtk_4_1
    libsoup_3
    glib-networking

    # Image decoding / libvips dependencies
    vips
    libexif
    pcre2
    libwebp
    dav1d
    libheif
    libjxl
    libde265
    libhwy
    lcms2
    openjpeg
    libpng
    libjpeg
    libtiff
  ];

  extraInstallCommands = ''
    install -Dm 644 ${appimageContents}/Komelia.desktop -t $out/share/applications/
    install -Dm 644 ${appimageContents}/Komelia.png $out/share/icons/hicolor/256x256/apps/komelia.png
    install -Dm 644 ${appimageContents}/Komelia.png $out/share/icons/hicolor/256x256/apps/Komelia.png

    substituteInPlace $out/share/applications/Komelia.desktop \
      --replace-fail 'Exec=Komelia' 'Exec=komelia' \
      --replace-fail 'Icon=Komelia' 'Icon=komelia'

    echo "StartupWMClass=Komelia" >> $out/share/applications/Komelia.desktop

    mv $out/bin/komelia $out/bin/.komelia-unwrapped
    cat > $out/bin/komelia << 'EOF'
#!/bin/sh

is_socket_alive() {
  perl -MSocket -e '
    my $path = $ARGV[0];
    socket(my $s, PF_UNIX, SOCK_STREAM, 0) or exit 1;
    exit(connect($s, sockaddr_un($path)) ? 0 : 1);
  ' "$1" 2>/dev/null
}

if [ -z "$DISPLAY" ]; then
  for sock in /tmp/.X11-unix/X*; do
    if [ -S "$sock" ] && is_socket_alive "$sock"; then
      disp="''${sock##*/X}"
      if [ -n "$disp" ] && [ "$disp" != "*" ]; then
        export DISPLAY=":$disp"
        break
      fi
    fi
  done
fi

XWS_PID=""
if [ -z "$DISPLAY" ] && [ -n "$WAYLAND_DISPLAY" ]; then
  disp_num=12
  while :; do
    sock="/tmp/.X11-unix/X$disp_num"
    if [ -e "$sock" ]; then
      if ! is_socket_alive "$sock"; then
        rm -f "$sock" 2>/dev/null || true
        break
      fi
      disp_num=$((disp_num + 1))
    else
      break
    fi
  done

  PATH="@xwaylandPath@:$PATH" @xwaylandSatelliteBin@ ":$disp_num" &
  XWS_PID=$!

  for _ in $(seq 1 30); do
    if is_socket_alive "/tmp/.X11-unix/X$disp_num"; then
      break
    fi
    sleep 0.1
  done

  export DISPLAY=":$disp_num"
fi

cleanup() {
  if [ -n "$XWS_PID" ]; then
    kill "$XWS_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT INT TERM

mkdir -p /tmp/komelia/coil

"@out@/bin/.komelia-unwrapped" "$@"
EXIT_CODE=$?
cleanup
trap - EXIT INT TERM
exit $EXIT_CODE
EOF
    substituteInPlace $out/bin/komelia \
      --subst-var-by xwaylandPath "${xwayland}/bin" \
      --subst-var-by xwaylandSatelliteBin "${xwayland-satellite}/bin/xwayland-satellite" \
      --subst-var-by out "$out"
    chmod +x $out/bin/komelia
  '';

  meta = with lib; {
    description = "Desktop client for Komga";
    homepage = "https://github.com/Snd-R/Komelia";
    changelog = "https://github.com/Snd-R/Komelia/releases/tag/${version}";
    license = licenses.asl20;
    platforms = [ "x86_64-linux" ];
    mainProgram = "komelia";
  };
}
