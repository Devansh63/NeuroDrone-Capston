#!/bin/sh
# Stop typing out Docker build and run!

export $(xargs < docker_run.env)

if [ $TO_BUILD_IMAGE = true ]; then
    echo "Building Docker Image"
    sudo docker build -t $IMAGE_NAME .
fi

sudo docker run -it --rm --gpus all --ipc=host --ulimit memlock=-1 --shm-size=1g --network=host --mount type=bind,source="$(pwd)"/src,target=/app/ $IMAGE_NAME bash
