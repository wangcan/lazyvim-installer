#!/bin/bash
docker run -it --rm \
  -v "$PWD":/workspace \
  -v /data/docker/nvim/nvim-config:/root/.config/nvim \
  -v /data/docker/nvim/nvim-data:/root/.local/share/nvim \
  -v /data/docker/nvim/nvim-cache:/root/.cache/nvim \
  my-nvim:latest nvim "$@"
