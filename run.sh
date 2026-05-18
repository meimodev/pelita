#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP=""
DEVICE=""
MODE="debug"

usage() {
  cat <<EOF
Usage: ./run.sh [OPTIONS]

Run Flutter apps from the pelita monorepo.

Options:
  -a, --app <name>      App to run: pelita | web   (skips prompt)
  -d, --device <id>     Device ID (e.g. chrome, emulator-5554)
  -r, --release         Run in release mode
  -p, --profile         Run in profile mode
  -h, --help            Show this help

Without --app, you'll be prompted interactively.
Without --device, Flutter auto-detects the best target.

Examples:
  ./run.sh -a pelita
  ./run.sh -a web -d chrome
  ./run.sh -a pelita -r
EOF
  exit 0
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -a|--app)     APP="$2"; shift 2 ;;
    -d|--device)  DEVICE="$2"; shift 2 ;;
    -r|--release) MODE="release"; shift ;;
    -p|--profile) MODE="profile"; shift ;;
    -h|--help)    usage ;;
    *) echo "Unknown option: $1"; usage ;;
  esac
done

# Interactive app selection
if [[ -z "$APP" ]]; then
  echo "Which app?"
  select choice in pelita web quit; do
    case "$choice" in
      pelita) APP="pelita"; break ;;
      web)    APP="web"; break ;;
      quit)   exit 0 ;;
    esac
  done
fi

case "$APP" in
  pelita) DIR="$SCRIPT_DIR/apps/pelita" ;;
  web)    DIR="$SCRIPT_DIR/apps/pelita_web" ;;
  *)      echo "Unknown app: $APP. Use 'pelita' or 'web'."; exit 1 ;;
esac

# Interactive device selection
if [[ -z "$DEVICE" ]]; then
  echo ""
  echo "Detecting devices..."

  DEVICES_JSON="$(cd "$DIR" && flutter devices --machine 2>/dev/null || true)"

  # Parse id|label pairs. Prefer python3, fall back to awk-ish parsing.
  DEVICE_IDS=()
  DEVICE_LABELS=()
  if [[ -n "$DEVICES_JSON" ]] && command -v python3 >/dev/null 2>&1; then
    while IFS=$'\t' read -r id label; do
      [[ -z "$id" ]] && continue
      DEVICE_IDS+=("$id")
      DEVICE_LABELS+=("$label")
    done < <(printf '%s' "$DEVICES_JSON" | python3 -c "
import json, sys
data = sys.stdin.read().strip()
try:
    devs = json.loads(data)
except Exception:
    devs = []
    for line in data.splitlines():
        try: devs.append(json.loads(line))
        except: pass
for d in devs:
    name = d.get('name', '')
    plat = d.get('targetPlatform', '')
    sdk  = d.get('sdk', '')
    label = f\"{name}  ({plat}{', ' + sdk if sdk else ''})\"
    print(f\"{d.get('id','')}\t{label}\")
")
  fi

  if [[ ${#DEVICE_IDS[@]} -eq 0 ]]; then
    echo "No devices parsed. Falling back to manual entry."
    (cd "$DIR" && flutter devices 2>/dev/null) || true
    echo ""
    read -r -p "Device ID (leave empty for auto-detect): " DEVICE
  else
    echo ""
    echo "Select device:"
    PS3="> "
    options=()
    for i in "${!DEVICE_IDS[@]}"; do
      options+=("${DEVICE_LABELS[$i]} [${DEVICE_IDS[$i]}]")
    done
    options+=("auto-detect" "quit")
    select choice in "${options[@]}"; do
      [[ -z "$choice" ]] && { echo "Invalid choice."; continue; }
      case "$choice" in
        "auto-detect") DEVICE=""; break ;;
        "quit")        exit 0 ;;
        *)
          idx=$((REPLY - 1))
          if [[ $idx -ge 0 && $idx -lt ${#DEVICE_IDS[@]} ]]; then
            DEVICE="${DEVICE_IDS[$idx]}"
            break
          fi
          ;;
      esac
    done
  fi
fi

# Build command
CMD=(flutter run)
[[ -n "$DEVICE" ]] && CMD+=(-d "$DEVICE")
[[ "$MODE" != "debug" ]] && CMD+=(--"$MODE")

echo ""
echo "Running: cd $DIR && ${CMD[*]}"
echo "────────────────────────────────────────"
cd "$DIR" && exec "${CMD[@]}"
