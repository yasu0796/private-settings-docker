#!/bin/sh
set -e

PLATFORM=linux/arm64
# PLATFORM=linux/amd64 # not test

container build --platform ${PLATFORM} -f Dockerfile.systemd -t myubuntu:2204-machine --pull
container machine create --platform ${PLATFORM} myubuntu:2204-machine
container machine run -n myubuntu-2204-machine