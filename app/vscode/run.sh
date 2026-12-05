#!/bin/sh
set -e

docker compose build --pull

docker compose up -d
docker compose logs -f 
