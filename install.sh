#!/usr/bin/env bash
set -euo pipefail

REPO="https://github.com/Ter0zak/ter0music-toolbar"
BRANCH="${PLASMUSIC_BRANCH:-main}"
SOURCE="$(mktemp -d)"
TMP_APP=$(mktemp --suffix=.plasmusic-toolbar-fork)

trap 'rm -rf "$SOURCE" "$TMP_APP"' EXIT

echo "==> Cloning PlasMusic Toolbar ($BRANCH) ..."
git clone --depth 1 --branch "$BRANCH" "$REPO" "$SOURCE" >/dev/null 2>&1

echo "==> Installing widget ..."
if kpackagetool6 -t Plasma/Applet -l 2>/dev/null | grep -q '^plasmusic-toolbar-fork'; then
    kpackagetool6 -t Plasma/Applet -u "$SOURCE/src/"
else
    kpackagetool6 -t Plasma/Applet -i "$SOURCE/src/"
fi

echo ""
echo "==> PlasMusic Toolbar installed."
read -r -p "Restart PlasmaShell now? [y/N] " answer
if [[ "${answer,,}" == "y" || "${answer,,}" == "yes" ]]; then
    # `plasmashell --replace` waits for the running instance to quit, which may never happen. The
    # service manager stops it after a timeout instead.
    if systemctl --user is-active --quiet plasma-plasmashell.service 2>/dev/null; then
        echo "==> Restarting PlasmaShell, this can take up to a minute ..."
        systemctl --user restart plasma-plasmashell.service
    else
        plasmashell --replace &>/dev/null &
    fi
fi
