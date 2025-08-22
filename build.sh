#!/bin/bash

podman kill ansyslic

set -e

podman build --progress=plain -t ansyslic-base:latest -f Dockerfile.ansyslic-base
podman build --no-hostname --progress=plain -t ansyslic:latest .

podman create --replace --mount=type=bind,src=/k8s/ansyslic/logs,dst=/logs    -p 1055:1055 -p 1056:1056 --hostname="beastie.zappe.us" --network=bridge:alias=ansyslic --mac-address=00:1e:67:20:63:59 --name=ansyslic --restart=always ansyslic:latest

podman start ansyslic
