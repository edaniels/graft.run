#!/bin/sh
# Bootstrap installer for graft - fetches and runs the real install script from GitHub.
# Usage: curl --proto '=https' --tlsv1.2 -sSf https://graft.run/install.sh | sh

set -e

INSTALL_SCRIPT_URL="https://raw.githubusercontent.com/edaniels-org/graft/main/scripts/install.sh"

if command -v curl >/dev/null 2>&1; then
    INSTALL_SCRIPT="$(curl --proto '=https' --tlsv1.2 -sSf "$INSTALL_SCRIPT_URL")"
    exec sh -c "$INSTALL_SCRIPT" -- "$@"
elif command -v wget >/dev/null 2>&1; then
    INSTALL_SCRIPT="$(wget -qO- "$INSTALL_SCRIPT_URL")" || {
        echo "error: failed to fetch $INSTALL_SCRIPT_URL" >&2
        exit 1
    }
    exec sh -c "$INSTALL_SCRIPT" -- "$@"
else
    echo "error: need 'curl' or 'wget' (neither found)" >&2
    exit 1
fi
