#!/bin/sh

docker stop llm-develoyment
docker rm llm-develoyment
docker run -d \
  --memory 24g \
  --shm-size 10g \
  --restart=always \
  --gpus 'all,"capabilities=compute,video,graphics,utility"' \
  --name llm-develoyment \
  --network host \
  -v /home:/home \
  -e MY_UID=$(id -u) \
  -e MY_USER=$(id -un) \
  llm-develoyment \
  /my_entry.sh
