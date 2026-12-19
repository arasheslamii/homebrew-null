#!/bin/sh
# Null installer for macOS: downloads the release binary, checks its SHA-256, installs it.
#   curl -fsSL https://raw.githubusercontent.com/arasheslamii/homebrew-null/main/install.sh | sh
# Options (env): NULL_VERSION=0.8.0  NULL_INSTALL_DIR=~/.local/bin
set -eu
REPO="arasheslamii/homebrew-null"
say() { printf '%s\n' "$*"; }
die() { printf 'null install: %s\n' "$*" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || die "only macOS is supported for now (Linux is planned)."
case "$(uname -m)" in
  arm64)  TARGET=aarch64-apple-darwin ;;
  x86_64) TARGET=x86_64-apple-darwin ;;
  *) die "unsupported CPU: $(uname -m)" ;;
esac

VERSION="${NULL_VERSION:-}"
if [ -z "$VERSION" ]; then
  VERSION=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
    | sed -n 's/.*"tag_name": *"v\{0,1\}\([^"]*\)".*/\1/p' | head -n1)
  [ -n "$VERSION" ] || die "couldn't find the latest release."
fi

DIR="${NULL_INSTALL_DIR:-$HOME/.local/bin}"
FILE="null-$VERSION-$TARGET.tar.gz"
BASE="https://github.com/$REPO/releases/download/v$VERSION"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

say "Downloading Null $VERSION for ${TARGET}..."
curl -fsSL -o "$TMP/$FILE" "$BASE/$FILE" || die "download failed: $BASE/$FILE"
curl -fsSL -o "$TMP/SHA256SUMS" "$BASE/SHA256SUMS" || die "couldn't download checksums."
WANT=$(grep " $FILE\$" "$TMP/SHA256SUMS" | cut -d' ' -f1)
GOT=$(shasum -a 256 "$TMP/$FILE" | cut -d' ' -f1)
[ -n "$WANT" ] && [ "$WANT" = "$GOT" ] || die "checksum mismatch; not installing."

tar -xzf "$TMP/$FILE" -C "$TMP"
mkdir -p "$DIR"
install -m 755 "$TMP/null" "$DIR/null"
say "Installed: $DIR/null ($("$DIR/null" --version))"

case ":$PATH:" in
  *":$DIR:"*) ;;
  *) say ""
     say "Add it to your PATH (then open a new terminal):"
     say "  echo 'export PATH=\"$DIR:\$PATH\"' >> ~/.zshrc" ;;
esac
say ""
say "Start with:  null"
