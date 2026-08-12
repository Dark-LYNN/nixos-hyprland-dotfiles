#!/usr/bin/env sh
set -eu

SRC=/etc/nixos/
DEST="$(cd "$(dirname "$0")" && pwd)/etc/nixos/"

mkdir -p "$DEST"
rsync -a --delete --itemize-changes "$SRC" "$DEST"

UUID_RE='/dev/disk/by-uuid/[0-9A-Fa-f-]+'
PLACEHOLDER='/dev/disk/by-uuid/xxxxxxx-xxxx-xxxx-xxxx-xxxxxxxx'
IP_RE='(([0-9]{1,3}\.){3}[0-9]{1,3})((:[0-9]+)|(/[0-9]{1,2}))?'
PRIVKEY_RE='(privateKeyFile[[:space:]]*=[[:space:]]*")[^"]*"'
NET_FW_RE='^[[:space:]]*networking\.firewall\.enable = [^;]*;'
CSPELL_RE='^[[:space:]]*## cSpell:disable'
for f in "$DEST"*.nix; do
    if grep -Eq "$UUID_RE" "$f" 2>/dev/null; then
        sed -i -E "s|$UUID_RE|$PLACEHOLDER|g" "$f"
        echo "scrubbed uuid in $(basename "$f")"
    fi
    if grep -Eq "$IP_RE" "$f" 2>/dev/null; then
        sed -i -E "s@$IP_RE@x.x.x.x\3@g" "$f"
        echo "scrubbed ip in $(basename "$f")"
    fi
    if grep -Eq "$PRIVKEY_RE" "$f" 2>/dev/null; then
        sed -i -E "s|$PRIVKEY_RE|\1REDACTED\"|g" "$f"
        echo "redacted privateKeyFile in $(basename "$f")"
    fi
    if grep -Eq "$NET_FW_RE" "$f" 2>/dev/null; then
        sed -i -E "/$NET_FW_RE/d" "$f"
        echo "scrubbed net config in $(basename "$f")"
    fi
    if grep -Eq "$CSPELL_RE" "$f" 2>/dev/null; then
        sed -i -E "/$CSPELL_RE/d" "$f"
        echo "removed cSpell comment in $(basename "$f")"
    fi
done
