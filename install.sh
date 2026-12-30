#!/bin/sh
# racecheck installer: downloads the Linux x86_64 release tarball,
# verifies its SHA256 checksum, and installs the binary.
set -eu

VERSION="${RACECHECK_VERSION:-v0.2.0}"
INSTALL_DIR="${RACECHECK_INSTALL_DIR:-$HOME/.local/bin}"
BASE_URL="${RACECHECK_BASE_URL:-https://github.com/frpboy/racecheck/releases/download/$VERSION}"
ARCHIVE="racecheck-$VERSION-linux-x86_64.tar.gz"

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) ;;
  *)
    echo "racecheck: prebuilt binary is Linux x86_64 only." >&2
    echo "Build from source: https://github.com/frpboy/racecheck" >&2
    exit 1
    ;;
esac

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT INT TERM

echo "Downloading racecheck $VERSION..."
curl -fsSL "$BASE_URL/$ARCHIVE" -o "$TMP/$ARCHIVE"
curl -fsSL "$BASE_URL/$ARCHIVE.sha256" -o "$TMP/$ARCHIVE.sha256"

echo "Verifying SHA256..."
(cd "$TMP" && sha256sum -c "$ARCHIVE.sha256" > /dev/null)

tar -xzf "$TMP/$ARCHIVE" -C "$TMP"
mkdir -p "$INSTALL_DIR"
install -m 0755 "$TMP/racecheck-$VERSION-linux-x86_64/racecheck" "$INSTALL_DIR/racecheck"

echo "Installed: $INSTALL_DIR/racecheck"
"$INSTALL_DIR/racecheck" --version
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) echo "Note: $INSTALL_DIR is not on your PATH." ;;
esac
