#!/usr/bin/env bash
set -Eeuo pipefail

APP=proton-low-latency-installer
BIN_DIR=${BIN_DIR:-"$HOME/.local/bin"}
SOURCE_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SOURCE="$SOURCE_DIR/proton-low-latency"
DEST="$BIN_DIR/proton_low_latency"

die() { printf '%s: %s\n' "$APP" "$*" >&2; exit 1; }

if [[ ${1:-} == --uninstall ]]; then
  if [[ -e $DEST || -L $DEST ]]; then
    rm -- "$DEST"
    printf 'Removed %s\n' "$DEST"
  else
    printf 'Not installed: %s\n' "$DEST"
  fi
  exit 0
fi

[[ $# -eq 0 ]] || die 'usage: ./install.sh [--uninstall]'
[[ -f $SOURCE ]] || die "wrapper script not found: $SOURCE"
mkdir -p "$BIN_DIR"
install -m 0755 "$SOURCE" "$DEST"
printf 'Installed %s\n' "$DEST"

case :$PATH: in
  *:"$BIN_DIR":*) ;;
  *) printf 'Add this to your shell profile if needed:\n  export PATH="%s:$PATH"\n' "$BIN_DIR" ;;
esac

printf '\nSteam launch options:\n  LOW_LATENCY=nightly proton_low_latency %%command%%\n'
