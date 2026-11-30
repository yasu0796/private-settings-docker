#!/bin/sh
container build -f Dockerfile.machine -t myoraclelinux:10-machine --pull
container machine create myoraclelinux:10-machine
container machine run -n myoraclelinux-10-machine