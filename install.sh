#!/usr/bin/env bash
# Installs this config for herdr. Backs up your existing config first.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/config.toml"
DEST_DIR="${HOME}/.config/herdr"
DEST="${DEST_DIR}/config.toml"

mkdir -p "${DEST_DIR}"
if [ -f "${DEST}" ]; then
  BACKUP="${DEST}.backup-$(date +%Y%m%d-%H%M%S)"
  cp "${DEST}" "${BACKUP}"
  echo "Backed up existing config to ${BACKUP}"
fi

cp "${SRC}" "${DEST}"
echo "Installed ${DEST}"

herdr config check
herdr server reload-config || echo "herdr server not running; settings load next time you start herdr."
echo "Done. To undo: copy your backup file back to ${DEST}"
