#!/usr/bin/env bash
set -e

for i in scripts/*.sh; do
    echo "== Running $i =="
    # Run each script from a fresh login shell so it picks up PATH/env changes within a single run
    # (e.g. 02-symlink-configs)
    zsh -lc '"$0"' "$i"
    echo -e "\n"
done
