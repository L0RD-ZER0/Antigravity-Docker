#!/usr/bin/env bash

CNF_DIR='/mnt/c/Users/Zero/Codeworks/Antigravity-Config'
WS_DIR='/mnt/c/Users/Zero/Codeworks/Antigravity'


docker rm -f antigravity-docker

docker run \
  --security-opt seccomp=unconfined \
  --cap-add=SYS_ADMIN \
  -v '/tmp/.X11-unix:/tmp/.X11-unix' \
  -v '/mnt/wslg:/mnt/wslg' \
  -v '/run/user/1002:/run/user/1002' \
  -v "$WS_DIR:/workspace" \
  -v "$CNF_DIR:/root/.antigravity" \
  -e DISPLAY="$DISPLAY" \
  -e WAYLAND_DISPLAY="$WAYLAND_DISPLAY" \
  -e XDG_RUNTIME_DIR='/run/user/1002' \
  -e PULSE_SERVER="$PULSE_SERVER" \
  --shm-size='4g' \
  --name antigravity-docker \
  antigravity-docker # antigravity-ide --wait --verbose
