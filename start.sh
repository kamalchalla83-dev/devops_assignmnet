#!/bin/sh

dockerd-entrypoint.sh &

sleep 10

k3d cluster create wiki -p "80:80@loadbalancer" --k3s-arg "--disable=traefik@server:0"

kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/cloud/deploy.yaml

docker build -t wiki-service:latest wiki-service
k3d image import wiki-service:latest -c wiki

helm install wiki ./wiki-chart

tail -f /dev/null

