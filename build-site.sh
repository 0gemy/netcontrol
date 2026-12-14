#!/usr/bin/env bash
set -euo pipefail
mkdir -p public
cp index.html versions.json public/
fetch_file() {
  local output="public/$1"
  curl -fsSL "https://drive.usercontent.google.com/download?id=$2&export=download&confirm=t" -o "$output"
}
fetch_apk() {
  local output="public/netcontrol-$1.apk"
  curl -fsSL "https://drive.usercontent.google.com/download?id=$2&export=download&confirm=t" -o "$output"
  printf '%s  %s\n' "$3" "$output" | sha256sum -c -
}
fetch_file icon-512.png 1etvqzXRECdjLwGO4hTa2lXP0Hx6PJf9F
fetch_file icon-192.png 13SskwIqkq4UNOpExBX6bPx40vyDr90L9
fetch_apk 1.6.2 1Nn4k2_5LMklf_qBdFonKAc2WbnRwNCfC 17f584f30be0249c3cdef6e399c3c81b6633785d4f2f632e93f063defa6862fd
fetch_apk 1.7.0 1lonOS4aZ2SxULw9_SSnUW8wz_bG6zwqJ d77005c6196d1149db336598f6f43106c43ab34031b181d112fd70a27296be4f
fetch_apk 2.0.0 1Qw5sUpvBNscgo2lSq20ZRyyRC52t8gB- 7b003c2f129d7bdd23713c99a029bace1655ed7261b6b69c13348caccce38dbd
fetch_apk 2.0.1 1LPO6NyDV3fu3uMvU4YdeWK1EClYpuW8w 0c7c0300ea9754a272ce2eb0d85f40c7e5a3fc284b2d44db75b33e64af6c88a5
fetch_apk 2.0.2 14RxgsQ3bL4k2DtAWGp_oRPirJLUCWg6d e4cefcd2ec492d4ae40f601bc592a0ab550e6a51a56279f8dd8dc2daad6b8aab
