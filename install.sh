#!/bin/zsh
# Time Assistant – Installation / Neuinstallation der neuesten Version.
# Aufruf im Terminal:
#   curl -fsSL https://raw.githubusercontent.com/NM-MGNFY/time-assistant-releases/main/install.sh | zsh
set -e
BASE="https://github.com/NM-MGNFY/time-assistant-releases/releases/latest/download"
DEST_DIR="$HOME/Applications"
DEST="$DEST_DIR/Time Assistant.app"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

echo "→ Suche neueste Version …"
curl -fsSL "$BASE/version.json" -o "$TMP/version.json"
read VERSION FILE SHA < <(/usr/bin/python3 -c 'import json,sys; d=json.load(open(sys.argv[1])); print(d["version"], d["file"], d["sha256"])' "$TMP/version.json")
[[ "$FILE" == Time-Assistant-*.zip && "$FILE" != */* ]] || { echo "Ungültige Versionsdatei"; exit 1; }

echo "→ Lade Time Assistant $VERSION …"
curl -fSL --progress-bar "$BASE/$FILE" -o "$TMP/app.zip"
[[ "$(shasum -a 256 "$TMP/app.zip" | cut -d' ' -f1)" == "$SHA" ]] || { echo "Prüfsumme stimmt nicht – Abbruch."; exit 1; }

ditto -x -k "$TMP/app.zip" "$TMP/x"
codesign --verify --deep --strict -R='identifier "com.mgnfy.timeassistant"' "$TMP/x/Time Assistant.app" \
  || { echo "Signatur ungültig – Abbruch."; exit 1; }

echo "→ Installiere nach $DEST_DIR …"
pkill -x TimeAssistant 2>/dev/null && sleep 2 || true
mkdir -p "$DEST_DIR"
rm -rf "$DEST"
ditto "$TMP/x/Time Assistant.app" "$DEST"
xattr -dr com.apple.quarantine "$DEST" 2>/dev/null || true
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$DEST" >/dev/null 2>&1 || true
open "$DEST"
echo "✓ Time Assistant $VERSION ist installiert und gestartet."
echo "  Beim ersten Start: Bedienungshilfen-Zugriff erlauben und in den Einstellungen den eigenen monday-Token eintragen."
echo "  Updates kommen ab jetzt automatisch."
