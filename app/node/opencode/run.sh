#!/bin/sh
docker compose build --pull
docker compose up -d
docker compose attach opencode
