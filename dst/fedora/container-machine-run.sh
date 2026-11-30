#!/bin/sh
set -e

container build -f Dockerfile.machine -t myfedora:45-machine --pull
container machine create myfedora:45-machine
container machine run -n myfedora-45-machine
