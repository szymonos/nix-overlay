# sofka from its GitHub release binaries instead of a source build.
# Bumped by scripts/bump-release.sh (daily workflow); hashes come from the release's SHA256SUMS.
# bins: sofka
{ pkgs }:
let
  version = "0.42.1";
  targets = {
    x86_64-linux = { triple = "x86_64-unknown-linux-musl"; sha256 = "40af14fafc0badd3a2e5dbcea322313d8c33bc2f1db1dd692b7ef92e94954890"; };
    aarch64-linux = { triple = "aarch64-unknown-linux-musl"; sha256 = "45174bde3ba43e74780469b4b069c966d5e764e1ecf09173d375e32ba080f9b4"; };
    x86_64-darwin = { triple = "x86_64-apple-darwin"; sha256 = "0112e7fd97a49994dcccd246307ee628f4c228e0ecd9ad811ad6c012fcf1a0ff"; };
    aarch64-darwin = { triple = "aarch64-apple-darwin"; sha256 = "9dee7cc136e934249db52e25187bc4b2489fd2516170173d71406caf5576cbbc"; };
  };
  t = targets.${pkgs.stdenv.hostPlatform.system};
in
[
  (pkgs.stdenvNoCC.mkDerivation {
    pname = "sofka";
    inherit version;
    src = pkgs.fetchurl {
      url = "https://github.com/nklmilojevic/sofka/releases/download/v${version}/sofka-v${version}-${t.triple}.tar.gz";
      inherit (t) sha256;
    };
    # the archive is flat: the binary next to license files
    sourceRoot = ".";
    installPhase = "install -Dm755 sofka $out/bin/sofka";
  })
]
