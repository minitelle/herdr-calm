#!/usr/bin/env bash
# Applies the herdr-calm config. Backs up your current config first.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="${ROOT}/terminal/config.toml"
DEST="${HERDR_CONFIG_PATH:-${XDG_CONFIG_HOME:-$HOME/.config}/herdr/config.toml}"
BACKUP_DIR="$(dirname "${DEST}")/herdr-calm-backups"

mkdir -p "$(dirname "${DEST}")" "${BACKUP_DIR}"

# Validate the new config before touching anything.
TMP="$(mktemp -d)"
trap 'rm -rf "${TMP}"' EXIT
mkdir -p "${TMP}/herdr"
cp "${SRC}" "${TMP}/herdr/config.toml"
if ! XDG_CONFIG_HOME="${TMP}" HOME="${TMP}" herdr config check | grep -q "config: ok"; then
  echo "herdr-calm config failed validation; nothing changed." >&2
  exit 1
fi

if [ -f "${DEST}" ]; then
  BACKUP="${BACKUP_DIR}/config.toml.$(date +%Y%m%d-%H%M%S)"
  cp "${DEST}" "${BACKUP}"
  cp "${DEST}" "${BACKUP_DIR}/latest.toml"
  echo "Backed up your config to ${BACKUP}"
fi

cp "${SRC}" "${DEST}"
echo "Applied calm setup to ${DEST}"
herdr config check
herdr server reload-config 2>/dev/null || echo "herdr is not running; settings apply next launch."
echo "To undo: run the 'Restore previous config' action, or: bash scripts/restore-terminal.sh"
