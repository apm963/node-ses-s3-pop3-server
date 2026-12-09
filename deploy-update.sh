#!/bin/bash
git pull
docker build -t node-ses-s3-pop3-server:latest .
docker stack deploy -c docker-compose.yml node-pop3-s3
docker service update --force $( docker service ls | grep 'node-pop3-s3' | awk '{print $1}' )
docker service logs --tail 1 -f $( docker service ls | grep 'node-pop3-s3' | awk '{print $1}' )
