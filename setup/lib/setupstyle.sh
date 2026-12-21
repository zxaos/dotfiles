# shellcheck shell=bash
# Source this file, don't execute it. Expects the working directory to be setup/.
#
# load_setupstyle: sets $setupstyle from .setupstyle.sh, prompting and saving
# the choice if it isn't set yet. Returns 1 if the style has no matching Brewfile.

load_setupstyle() {
    local -r prefs=.setupstyle.sh

    if [ -f "$prefs" ]; then
        # shellcheck source=/dev/null  # generated per-machine, gitignored
        . "$prefs"
    fi

    if [ -z "$setupstyle" ]; then
        read -r -p "Setup style? (home | work | home-laptop): " setupstyle
        echo "setupstyle=${setupstyle}" > "$prefs"
    fi

    if [ ! -f "Brewfile-${setupstyle}" ]; then
        rm -f "$prefs"
        echo "Error: unknown setup style '${setupstyle}'" >&2
        return 1
    fi
}
