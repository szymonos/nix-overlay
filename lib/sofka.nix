# sofka from its GitHub release binaries instead of a source build.
# Bumped by scripts/bump-release.sh (daily workflow); hashes come from the release's SHA256SUMS.
# bins: sofka
{ pkgs }:
let
  version = "0.42.2";
  targets = {
    x86_64-linux = { triple = "x86_64-unknown-linux-musl"; sha256 = "1ba6074024435bea72134b986f9a61c1f715ff96bf8c717345cc1de0866ebbc3"; };
    aarch64-linux = { triple = "aarch64-unknown-linux-musl"; sha256 = "e861a6a7f0d9391e040f04d15254fcf15390c657862d615a141f65bc3000e8cb"; };
    x86_64-darwin = { triple = "x86_64-apple-darwin"; sha256 = "2378ebce67aa45a73453d2626f501a35522c3539fb5e71834d23a369373fcb90"; };
    aarch64-darwin = { triple = "aarch64-apple-darwin"; sha256 = "aeedaa6fbfe8dd9b72452d0325ae4cffe0026f5ab0e79512e7805bd1219f70bd"; };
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
