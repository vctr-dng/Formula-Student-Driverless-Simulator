#!/usr/bin/env bash

set -euo pipefail

FSDS_DIR="${HOME}/Formula-Student-Driverless-Simulator"
UE_DIR="${HOME}/UnrealEngine"
PROJ="${FSDS_DIR}/UE4Project/FSOnline.uproject"
OUT="${FSDS_DIR}/build"

if [[ ! -d "$FSDS_DIR" ]]; then
  echo "Error: $FSDS_DIR does not exist" >&2
  echo "If it is not in the home directory, you can create a symlink to it." >&2
  echo "Example: ln -s /path/to/Formula-Student-Driverless-Simulator $FSDS_DIR" >&2
  echo "/path/to/Formula-Student-Driverless-Simulator has to be an absolute path." >&2
  exit 1
fi

if [[ ! -d "$UE_DIR" ]]; then
  echo "Error: $UE_DIR does not exist" >&2
  echo "If it is not in the home directory, you must create a symlink to it." >&2
  echo "Example: ln -s /path/to/UnrealEngine $UE_DIR" >&2
  echo "/path/to/UnrealEngine has to be an absolute path." >&2
  exit 1
fi

mkdir -p "$OUT"

$UE_DIR/Engine/Binaries/ThirdParty/Mono/Linux/bin/mono \
  $UE_DIR/Engine/Binaries/DotNET/UnrealBuildTool.exe Development Linux \
  -Project=$PROJ -TargetType=Editor -Progress

"$UE_DIR/Engine/Build/BatchFiles/RunUAT.sh" BuildCookRun \
  -project="$PROJ" \
  -noP4 -unattended -utf8output \
  -platform=Linux \
  -clientconfig=Development \
  -target=Blocks \
  -build -cook -stage -pak -package \
  -archive -archivedirectory="$OUT"
