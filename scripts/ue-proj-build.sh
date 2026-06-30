#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "$SCRIPT_DIR/build-common.sh"

ensure_fsds_dir
ensure_ue_dir
ensure_project_file

"$UE_DIR/Engine/Binaries/ThirdParty/Mono/Linux/bin/mono" \
  "$UE_DIR/Engine/Binaries/DotNET/UnrealBuildTool.exe" Development Linux \
  "-Project=$PROJ" -TargetType=Editor -Progress
