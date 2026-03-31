#!/bin/bash
set -e

NAME="kubernetes-demo-api"
USERNAME="bryanlontoc"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE -f src/Dockerfile .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes manifests..."
kubectl apply -f k8s/deployment.yml
kubectl apply -f k8s/service.yml

echo "Restarting Kubernetes deployment to pull latest image..."
kubectl rollout restart deployment $NAME

echo "Cleaning up old local container..."
docker rm -f $NAME || true

echo "Getting pod status..."
kubectl get pods

echo "Getting service status..."
kubectl get services

echo "Fetching the main serice..."
kubectl get service $NAME-service
