#!/usr/bin/env bash
set -Eeuo pipefail

APP=proton-low-latency-installer
REPO=${PROTON_LOW_LATENCY_REPO:-Syntist/proton-low-latency-wrapper}
BRANCH=${PROTON_LOW_LATENCY_BRANCH:-main}
BIN_DIR=${BIN_DIR:-"$HOME/.local/bin"}
DEST="$BIN_DIR/proton_low_latency"
BASE="https://raw.githubusercontent.com/$REPO/$BRANCH"
TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/proton-low-latency-install.XXXXXX")
trap 'rm -rf "$TMP_DIR"' EXIT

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

[[ $# -eq 0 ]] || die 'usage: install.sh [--uninstall]'
command -v curl >/dev/null 2>&1 || die 'curl is required'
command -v install >/dev/null 2>&1 || die 'install (coreutils) is required'

curl --fail --silent --show-error --location "$BASE/proton-low-latency" -o "$TMP_DIR/proton-low-latency" ||
  die "could not fetch proton-low-latency from $BASE"

mkdir -p "$BIN_DIR"
install -m 0755 "$TMP_DIR/proton-low-latency" "$DEST"
printf 'Installed %s\n' "$DEST"

case :$PATH: in
  *:"$BIN_DIR":*) ;;
  *) printf 'Add this to your shell profile if needed:\n  export PATH="%s:$PATH"\n' "$BIN_DIR" ;;
esac

printf '\nSteam launch options:\n  LOW_LATENCY=nightly proton_low_latency %%command%%\n'
