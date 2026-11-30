#!/usr/bin/env bash
# Restores the config saved before herdr-calm was applied.
set -euo pipefail

DEST="${HERDR_CONFIG_PATH:-${XDG_CONFIG_HOME:-$HOME/.config}/herdr/config.toml}"
LATEST="$(dirname "${DEST}")/herdr-calm-backups/latest.toml"

if [ ! -f "${LATEST}" ]; then
  echo "No backup found at ${LATEST}; nothing to restore." >&2
  exit 1
fi

cp "${LATEST}" "${DEST}"
echo "Restored ${DEST} from ${LATEST}"
herdr config check
herdr server reload-config 2>/dev/null || echo "herdr is not running; settings apply next launch."
