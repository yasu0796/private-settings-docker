#!/bin/sh
cp -n llama_org.env llama.env
. ./llama.env

docker compose up --pull always -d server"${IMAGE_TYPE}"
