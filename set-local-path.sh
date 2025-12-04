#!/usr/bin/env -S nix shell nixpkgs#bash nixpkgs#coreutils nixpkgs#gnugrep nixpkgs#gnused -c bash

set -euo pipefail

ROOT="$(pwd)"

echo "Using root: $ROOT"

# library-that-depends-on-library
sed -i \
  "s|path:.*subflakes_broken/library\"|path:$ROOT/library\"|" \
  "$ROOT/library-that-depends-on-library/flake.nix"

# user-of-library-that-depends-on-library
sed -i \
  "s|path:.*subflakes_broken/library-that-depends-on-library\"|path:$ROOT/library-that-depends-on-library\"|" \
  "$ROOT/user-of-library-that-depends-on-library/flake.nix"

nix flake update --flake $ROOT/library-that-depends-on-library

echo "Done"
