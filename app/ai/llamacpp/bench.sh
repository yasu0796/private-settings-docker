#!/bin/sh
cp -n llama_org.env llama.env
. ./llama.env

docker compose run --pull always --rm bench"${IMAGE_TYPE}"
