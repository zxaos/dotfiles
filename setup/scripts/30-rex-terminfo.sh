#!/usr/bin/env bash
# Install Rex's terminfo (xterm-rex)

set -euo pipefail

echo "Ensuring rex terminfo is present"
if command -v rex >/dev/null 2>&1; then
    rex terminfo setup
fi
