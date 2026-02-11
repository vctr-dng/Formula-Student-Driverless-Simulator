#!/usr/bin/env bash

FSDS_DIR=$(dirname "$0")/../..
FSDS_DIR=$(realpath "$FSDS_DIR")


docker build -t formula-simulator . --build-arg USER_ID=$(id -u) --build-arg GROUP_ID=$(id -g)

# run docker with the following command: ./setup.sh && ./build.sh

docker run --rm -it -v $FSDS_DIR:/home/airsim/Formula-Student-Driverless-Simulator formula-simulator -c "./setup.sh && ./build.sh"
