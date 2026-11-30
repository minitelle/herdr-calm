#!/usr/bin/env bash
# Applies herdr-calm to the Herdr desktop app (Herdr.app).
# Copies the calm themes and merges the calm settings into the app's settings.json.
# Backs up your settings first. The app applies changes live; no restart needed.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP_HOME="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
BACKUP_DIR="${APP_HOME}/calm-backups"
SETTINGS="${APP_HOME}/settings.json"

command -v python3 >/dev/null || { echo "python3 is required." >&2; exit 1; }
mkdir -p "${APP_HOME}/themes" "${BACKUP_DIR}"

# Validate the calm files before changing anything.
python3 - "${ROOT}" <<'PY'
import json, sys, pathlib
root = pathlib.Path(sys.argv[1]) / "app"
for name in ("themes/calm-dark.json", "themes/calm-light.json", "settings.calm.json"):
    json.loads((root / name).read_text())
print("herdr-calm files are valid.")
PY

# Back up current settings (an empty marker means there was no settings file).
if [ -f "${SETTINGS}" ]; then
  cp "${SETTINGS}" "${BACKUP_DIR}/settings.json.$(date +%Y%m%d-%H%M%S)"
  # settings.latest.json keeps your ORIGINAL settings, so re-running apply never overwrites it.
  [ -f "${BACKUP_DIR}/settings.latest.json" ] || cp "${SETTINGS}" "${BACKUP_DIR}/settings.latest.json"
  echo "Backed up settings to ${BACKUP_DIR}"
else
  [ -f "${BACKUP_DIR}/settings.latest.json" ] || echo '{}' > "${BACKUP_DIR}/settings.latest.json"
fi

cp "${ROOT}/app/themes/calm-dark.json" "${ROOT}/app/themes/calm-light.json" "${APP_HOME}/themes/"

python3 - "${ROOT}/app/settings.calm.json" "${SETTINGS}" <<'PY'
import json, sys, pathlib
calm = json.loads(pathlib.Path(sys.argv[1]).read_text())
path = pathlib.Path(sys.argv[2])
current = json.loads(path.read_text()) if path.exists() else {}
for key, value in calm.items():
    if isinstance(value, dict) and isinstance(current.get(key), dict):
        current[key].update(value)   # keep other nested settings, such as custom sound files
    else:
        current[key] = value
path.write_text(json.dumps(current, indent=2) + "\n")
PY

echo "Applied the calm setup to ${APP_HOME}. Herdr.app picks it up live."
echo "On a dark Mac you get calm-dark; switch to Light appearance to see calm-light."
echo "To undo: bash scripts/restore-app.sh"
