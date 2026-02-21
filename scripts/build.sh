#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "$SCRIPT_DIR/build-common.sh"

usage() {
  cat <<'EOF'
Usage: ./scripts/build.sh [ue|fsds]

Targets:
  ue    Build AirSim and the UE project
  fsds  Build AirSim, UE project, and FSDS binary (default)
EOF
}

run_stage() {
  local name="$1"
  local script="$2"

  echo
  echo "==> $name"
  bash "$script"
}

TARGET="${1:-fsds}"

case "$TARGET" in
  ue|fsds)
    ;;
  -h|--help)
    usage
    exit 0
    ;;
  *)
    echo "Error: unknown target '$TARGET'" >&2
    usage
    exit 2
    ;;
esac

ensure_fsds_dir
ensure_ue_dir
ensure_project_file

run_stage "Building AirSim" "$SCRIPT_DIR/airsim-build.sh"
run_stage "Building UE project" "$SCRIPT_DIR/ue-proj-build.sh"

if [[ "$TARGET" == "fsds" ]]; then
  run_stage "Building FSDS binary" "$SCRIPT_DIR/fsds-build.sh"
fi

echo
echo "Build completed for target: $TARGET"
