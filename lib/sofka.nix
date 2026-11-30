# sofka from its GitHub release binaries instead of a source build.
# Bumped by scripts/bump-release.sh (daily workflow); hashes come from the release's SHA256SUMS.
# bins: sofka
{ pkgs }:
let
  version = "0.41.0";
  targets = {
    x86_64-linux = { triple = "x86_64-unknown-linux-musl"; sha256 = "73af6f822a0048fc1d733091bafd0f35b05a4d29008e3f4183af50ec8206ae5f"; };
    aarch64-linux = { triple = "aarch64-unknown-linux-musl"; sha256 = "f33d3863e8b6422c1b51c703d84f50202c7874bc00d8208b772830ca180f9f94"; };
    x86_64-darwin = { triple = "x86_64-apple-darwin"; sha256 = "c1d8c600e3048d40cf5398f487f7e15d0c8ab44dd676b1c7cae5aad801e8812c"; };
    aarch64-darwin = { triple = "aarch64-apple-darwin"; sha256 = "b41c583d29c991695e2eed2cf6a994c5627ba615a42edb81583472efabc57099"; };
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
