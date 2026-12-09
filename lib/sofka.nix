# sofka from its GitHub release binaries instead of a source build.
# Bumped by scripts/bump-release.sh (daily workflow); hashes come from the release's SHA256SUMS.
# bins: sofka
{ pkgs }:
let
  version = "0.44.1";
  targets = {
    x86_64-linux = { triple = "x86_64-unknown-linux-musl"; sha256 = "7ed143aa4c32556a90e9e4f5838e322eb51f3313c42d69ef02346a726104fc7b"; };
    aarch64-linux = { triple = "aarch64-unknown-linux-musl"; sha256 = "4c1c7fbec3446ea4a21fbbcd405307b4bbbcf03c1e9985c283fb9ed34b531c66"; };
    x86_64-darwin = { triple = "x86_64-apple-darwin"; sha256 = "b06add501a8aab672175c7ba1aa0e21c5a6fe9ed0175526afb5660973270cc86"; };
    aarch64-darwin = { triple = "aarch64-apple-darwin"; sha256 = "c41f2e055b7cc9cd2e19480d62cbbadd6f6268f24561f29a78cc9e5a35ce41c5"; };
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
