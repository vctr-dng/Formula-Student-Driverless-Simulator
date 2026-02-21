#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
source "$SCRIPT_DIR/build-common.sh"

ensure_fsds_dir

DOCKER_IMAGE="formula-simulator"

docker build -t "$DOCKER_IMAGE" "$FSDS_DIR/AirSim/docker_build" --build-arg USER_ID="$(id -u)" --build-arg GROUP_ID="$(id -g)"

docker run --rm -it -v "$FSDS_DIR:/home/airsim/Formula-Student-Driverless-Simulator" "$DOCKER_IMAGE" -c "./setup.sh && ./build.sh"
