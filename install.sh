#!/usr/bin/env bash
set -Eeuo pipefail

BASE="${SHADOWMAKER_BASE:-$HOME/shadowmaker_control_center}"
TARGET="$BASE/workflows/talk_communication"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==== INSTALL SHADOWMAKER TALK WORKFLOWS ===="
date
echo

mkdir -p "$TARGET"/{templates,docs,logs,bin}
mkdir -p "$HOME/.local/bin"

cp -a "$SRC_DIR/templates/." "$TARGET/templates/"
cp -a "$SRC_DIR/docs/." "$TARGET/docs/"
cp -a "$SRC_DIR/bin/talkwf" "$TARGET/bin/talkwf"
cp -a "$SRC_DIR/bin/talkwf" "$HOME/.local/bin/talkwf"

chmod +x "$TARGET/bin/talkwf" "$HOME/.local/bin/talkwf"

if [[ ! -f "$TARGET/logs/communication_log.csv" ]]; then
cp "$SRC_DIR/logs/communication_log.csv" "$TARGET/logs/communication_log.csv"
fi

cat > "$TARGET/README_INSTALLED.md" <<EOF_README

Shadowmaker TALK Workflows installiert

Pfad:

$TARGET

CLI:

talkwf new
talkwf email
talkwf repair
talkwf review
talkwf doctor

Wenn talkwf nicht gefunden wird:

export PATH="$HOME/.local/bin:$PATH"
EOF_README

echo "[OK] Installiert nach:"
echo "$TARGET"
echo
echo "[OK] CLI installiert:"
echo "$HOME/.local/bin/talkwf"
echo
echo "Teste mit:"
echo "talkwf doctor"
