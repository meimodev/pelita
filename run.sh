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
  echo "Attached devices:"
  cd "$DIR" && flutter devices --machine 2>/dev/null | python3 -c "
import json, sys
for line in sys.stdin:
    try:
        d = json.loads(line)
        print(f\"  {d['id']:30s} {d.get('name', '')}  ({d.get('targetPlatform', '')})\")
    except: pass
" 2>/dev/null || flutter devices 2>/dev/null

  echo ""
  read -r -p "Device ID (leave empty for auto-detect): " DEVICE
fi

# Build command
CMD=(flutter run)
[[ -n "$DEVICE" ]] && CMD+=(-d "$DEVICE")
[[ "$MODE" != "debug" ]] && CMD+=(--"$MODE")

echo ""
echo "Running: cd $DIR && ${CMD[*]}"
echo "────────────────────────────────────────"
cd "$DIR" && exec "${CMD[@]}"
