#!/usr/bin/env bash

cd "$(dirname "$0")/.." || exit 1
# shellcheck source-path=SCRIPTDIR/.. source-path=setup
. lib/setupstyle.sh
load_setupstyle || exit 1

brewtarget="Brewfile-${setupstyle}"

if command -v brew >/dev/null 2>&1; then
    qualifiedbrew=brew
elif command -v /opt/homebrew/bin/brew; then
    qualifiedbrew=/opt/homebrew/bin/brew
else
    echo "Can't find brew, you'll have to fix this manually"
    exit 1
fi

${qualifiedbrew} bundle --file "${brewtarget}"
