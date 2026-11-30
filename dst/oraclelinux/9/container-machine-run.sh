#!/bin/sh
container build -f Dockerfile.machine -t myoraclelinux:9-machine --pull
container machine create myoraclelinux:9-machine
container machine run -n myoraclelinux-9-machine