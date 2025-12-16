#!/bin/bash
set -e

aws ecr get-login-password --region $AWS_REGION \
 | docker login --username AWS --password-stdin $BACKEND_ECR

docker build -t backend ./backend
docker tag backend:latest $BACKEND_ECR:latest
docker push $BACKEND_ECR:latest
