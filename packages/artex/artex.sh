#!/bin/sh
# ARTEX launcher: run the console with per-user, writable runtime directories.
#
# Upstream resolves config.json, keys/, data/ and skills/ relative to the
# directory holding the executable. The packaged binary lives in /usr/lib/artex,
# which is read-only for users, so point those paths at the XDG data directory
# instead and seed the bundled skills there on first run.
set -eu

prefix=${XDG_DATA_HOME:-${HOME:?HOME is not set}/.local/share}/artex

export ARTEX_SKILL_DIR="${ARTEX_SKILL_DIR:-$prefix/skills}"
export ARTEX_JWT_KEY_DIR="${ARTEX_JWT_KEY_DIR:-$prefix/keys}"

mkdir -p "$ARTEX_JWT_KEY_DIR"
chmod 700 "$ARTEX_JWT_KEY_DIR"

if [ ! -d "$ARTEX_SKILL_DIR" ]; then
  mkdir -p "$prefix"
  cp -a /usr/share/artex/skills "$ARTEX_SKILL_DIR"
fi

# -data goes first so an explicit -data on the command line still wins.
exec /usr/lib/artex/artex -data "$prefix/data" "$@"
