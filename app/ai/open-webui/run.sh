#!/bin/sh
cp -n open-webui_org.env open-webui.env

docker compose up --pull always -d server
