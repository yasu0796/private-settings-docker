#!/bin/bash
cp -n devstack_org.env devstack.env
source devstack.env

IMAGE_NAME="mydevstack"
IMAGE_TAG="stream10-${VERSION//[\/.]/-}"

container build --build-arg VERSION="${VERSION}" -f Dockerfile -t "${IMAGE_NAME}:${IMAGE_TAG}" . --pull

container machine create --home-mount none "${IMAGE_NAME}:${IMAGE_TAG}"
container machine run --workdir /devstack --name "${IMAGE_NAME}-${IMAGE_TAG}"