#!/bin/sh
# Bottlebrush installer.
#
#   curl -fsSL https://raw.githubusercontent.com/NickDeChip/bottlebrush/main/install.sh | sh
#
# Clones the repo, builds the interpreter with Go and installs it as `bottlebrush`.
#
# Environment variables:
#   BOTTLEBRUSH_INSTALL_DIR  where to put the binary (default: ~/.local/bin)
#   BOTTLEBRUSH_REPO         repo to clone (default: the GitHub repo)
#   BOTTLEBRUSH_REF          branch or tag to build (default: the repo's default branch)

set -eu

REPO="${BOTTLEBRUSH_REPO:-https://github.com/NickDeChip/bottlebrush.git}"
INSTALL_DIR="${BOTTLEBRUSH_INSTALL_DIR:-$HOME/.local/bin}"

say() { printf '%s\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

need() {
  command -v "$1" >/dev/null 2>&1 || die "$1 is required but not installed. $2"
}

need git "Install it from https://git-scm.com"
need go "Install Go 1.19 or newer from https://go.dev/dl"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

say "Cloning $REPO ..."
if [ -n "${BOTTLEBRUSH_REF:-}" ]; then
  git clone --quiet --depth 1 --branch "$BOTTLEBRUSH_REF" "$REPO" "$WORK/src"
else
  git clone --quiet --depth 1 "$REPO" "$WORK/src"
fi

say "Building ..."
mkdir -p "$INSTALL_DIR"
(cd "$WORK/src" && go build -o "$INSTALL_DIR/bottlebrush" ./cmd/bottlebrush)

say "Installed bottlebrush to $INSTALL_DIR/bottlebrush"

case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *)
    say ""
    say "$INSTALL_DIR is not on your PATH. Add this to your shell profile:"
    say "  export PATH=\"$INSTALL_DIR:\$PATH\""
    ;;
esac

say ""
say "Try it:  bottlebrush        (REPL)"
say "         bottlebrush file.botb"
