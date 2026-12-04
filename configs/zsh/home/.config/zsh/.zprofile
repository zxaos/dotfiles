if [[ $ZDOTDEBUG ]]; then
  # shellcheck disable=SC2296
  echo "sourcing ${(%):-%N}"
fi

# Load paths
# This is earlier than normal zshrc / autoload so that it fires for noninteractive terminals too
# It's outside of zshenv to work around macos's path_helper in /etc/zprofile

## homebrew
if [ -f /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -f /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
else
  echo "WARNING: no homebrew paths added!"
fi

## local bin, if needed
# path=("$HOME/.local/bin" $path)

## rust
# (NB: we must _not_ quote path here or else the expansion doesn't work properly)
# shellcheck disable=SC2206
path=("$CARGO_HOME/bin" $path)
