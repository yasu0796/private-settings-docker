#!/bin/sh
set -e

cp -n devstack_org.env devstack.env

docker pull ubuntu:22.04
docker compose --env-file ./devstack.env build
docker compose --env-file ./devstack.env up -d

echo "sudo -u stack ./stack.sh"

docker compose exec -it devstack bash
