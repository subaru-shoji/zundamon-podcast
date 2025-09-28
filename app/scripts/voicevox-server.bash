#!/usr/bin/env bash

docker pull voicevox/voicevox_engine:nvidia-latest
docker run -d --name voicevox --rm --gpus all -p '127.0.0.1:50021:50021' voicevox/voicevox_engine:nvidia-latest