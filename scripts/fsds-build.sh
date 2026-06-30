#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "$SCRIPT_DIR/build-common.sh"

ensure_fsds_dir
ensure_ue_dir
ensure_project_file

OUT="${FSDS_DIR}/build"

mkdir -p "$OUT"

"$UE_DIR/Engine/Build/BatchFiles/RunUAT.sh" BuildCookRun \
  -project="$PROJ" \
  -noP4 -unattended -utf8output \
  -platform=Linux \
  -clientconfig=Development \
  -target=Blocks \
  -build -cook -stage -pak -package \
  -archive -archivedirectory="$OUT"

if [[ -f "$OUT/LinuxNoEditor/Blocks.sh" ]]; then
  mv "$OUT/LinuxNoEditor/Blocks.sh" "$OUT/LinuxNoEditor/FSDS.sh"
else
  echo "Error: Blocks.sh not found, the build was not successful" >&2
  exit 1
fi
