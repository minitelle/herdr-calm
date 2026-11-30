#!/usr/bin/env bash
# Restores the Herdr.app settings saved before herdr-calm was applied.
set -euo pipefail

APP_HOME="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
LATEST="${APP_HOME}/calm-backups/settings.latest.json"

if [ ! -f "${LATEST}" ]; then
  echo "No backup found at ${LATEST}; nothing to restore." >&2
  exit 1
fi

cp "${LATEST}" "${APP_HOME}/settings.json"
rm -f "${APP_HOME}/themes/calm-dark.json" "${APP_HOME}/themes/calm-light.json"
echo "Restored ${APP_HOME}/settings.json and removed the calm themes."
