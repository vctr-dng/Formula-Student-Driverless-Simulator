#!/usr/bin/env bash

FSDS_DIR="${HOME}/Formula-Student-Driverless-Simulator"
UE_DIR="${HOME}/UnrealEngine"
PROJ="${FSDS_DIR}/UE4Project/FSOnline.uproject"

ensure_fsds_dir() {
  if [[ -d "$FSDS_DIR" ]]; then
    return
  fi

  echo "Error: $FSDS_DIR does not exist" >&2
  echo "If it is not in the home directory, you can create a symlink to it." >&2
  echo "Example: ln -s /path/to/Formula-Student-Driverless-Simulator $FSDS_DIR" >&2
  echo "/path/to/Formula-Student-Driverless-Simulator has to be an absolute path." >&2
  exit 1
}

ensure_ue_dir() {
  if [[ -d "$UE_DIR" ]]; then
    return
  fi

  echo "Error: $UE_DIR does not exist" >&2
  echo "If it is not in the home directory, you must create a symlink to it." >&2
  echo "Example: ln -s /path/to/UnrealEngine $UE_DIR" >&2
  echo "/path/to/UnrealEngine has to be an absolute path." >&2
  exit 1
}

ensure_project_file() {
  if [[ -f "$PROJ" ]]; then
    return
  fi

  echo "Error: Unreal project file not found: $PROJ" >&2
  echo "Verify your Formula-Student-Driverless-Simulator checkout or symlink." >&2
  exit 1
}
