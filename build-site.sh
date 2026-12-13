#!/usr/bin/env bash
set -euo pipefail
mkdir -p public
cp index.html versions.json public/
fetch_apk() {
  local output="public/netcontrol-$1.apk"
  curl -fsSL "https://drive.usercontent.google.com/download?id=$2&export=download&confirm=t" -o "$output"
  printf '%s  %s\n' "$3" "$output" | sha256sum -c -
}
fetch_apk 1.6.2 1Nn4k2_5LMklf_qBdFonKAc2WbnRwNCfC 17f584f30be0249c3cdef6e399c3c81b6633785d4f2f632e93f063defa6862fd
fetch_apk 1.7.0 1lonOS4aZ2SxULw9_SSnUW8wz_bG6zwqJ d77005c6196d1149db336598f6f43106c43ab34031b181d112fd70a27296be4f
