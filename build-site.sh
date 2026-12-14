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
fetch_apk 1.7.0 1lonOS4aZ2SxULw9_SSnUW8wz_bG6zwqJ d77005c6196d1149db336598f6f43106c43ab34031b181d112fd70a27296be4f
fetch_apk 2.0.0 1Qw5sUpvBNscgo2lSq20ZRyyRC52t8gB- 7b003c2f129d7bdd23713c99a029bace1655ed7261b6b69c13348caccce38dbd
fetch_apk 2.0.2 14RxgsQ3bL4k2DtAWGp_oRPirJLUCWg6d e4cefcd2ec492d4ae40f601bc592a0ab550e6a51a56279f8dd8dc2daad6b8aab
fetch_apk 2.0.3 1hLR3_lDRq5WBcQcOusrGLYYZrbTyAEgr fcae5b6f43cc619fa5254150d8b3663729a57283979cf03ef59998c69fc05a34
fetch_apk 2.0.4 1bgoXtbsgnRQNnhUH9_lJl-TFzEBZAnvt 97507278da33634eec4b054c9ad1bf41e6e1e78f14b8e346070400473d5565bb
fetch_apk 2.0.5 1OjhlujDrADLXU1gPZpYV2EB19XbGoQDe 0b92b6579e772663bc7343c8cee09d76285268542da3d81dace9050ac136edda
fetch_apk 2.0.6 1mdi3_avkvViDvUhCoP3325Nmq2ie_bk3 c07c82c1ecda5ff49dd068f8806406cce95ef3cbe7281b279035d8304fd56f5a
fetch_apk 2.0.7 14QBfLLuKfIQ4ElSAsXbedMnLANxsr_wi c2a62d196396a823972cc3ff8b8049145b865419e1bfb9c22a1aad1006a27bac
fetch_apk 2.0.8 1vZ9ngo1g1TEjmvFBqVr3RNGcA3oOVu-_ 567fcdff88a080f8aa70312e46c08c377685425a3bd69bab678c7215ee3c60a3
fetch_apk 2.0.9 1EfgemmcV4hDQIercCHWIfA4MY4hG7zcM 985f8d2315fc92f4875c17b02c289f95df5a5e892a8b44f9f06fef9ed06db1ab
fetch_apk 2.0.10 1EzztXiqlrgW0_hzeyfUq0Fa74tjeN58S d0737522f85ad9f2159e7bf901822974db002df204484a92cff3810f6f310fe7
fetch_apk 2.0.11 1RkFVGwa6FN3bK2l4IRgCrGFJ2EPkiHnC c5d3ea403576ecf23fcecb7362d0bbbce5eabedab5bf69b9ffb2346fe6ca04db
fetch_apk 2.0.12 1dglLFe9nNygSnUTvTehRIxLhbxts3O5O 4dd8f53e347a57d81693469d82ca2f08552e0f6a45d947b78b71f565211f1b8a
fetch_apk 2.0.13 1npudFMLyX0aed9ME6Z58zyGVQvHjwxTX 5f81b5b6ff9de61be8af8024f03eb58c7827295cb0afdc63a3d5ea9379b09b06
fetch_apk 2.0.14 1ZEI_odNug0L8808fIf9Kac-vX-_6jO6B db0c3afb49b6ee268f5e505722594b5d0acb9d2d117feb0f71c88d064eea4e1d
fetch_apk 2.0.15 1MUVC-iokfL6MJo7W-FR52MUeAnQbw3SC 193d2544b2536f46fa7def97c7a276aebdb101743728df3bb5ac829662eadf00
fetch_apk 2.0.16 1EXsdQQDMFFT4kb8PcRnJ3qhjFtfxfaD1 4cfde1f8c582ebb262d6d9c846bcc199c3aba2cc44a749e2915ada040fe3ced1
