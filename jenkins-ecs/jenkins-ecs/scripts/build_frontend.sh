#!/bin/bash
set -e

aws ecr get-login-password --region $AWS_REGION \
 | docker login --username AWS --password-stdin $FRONTEND_ECR

docker build -t frontend ./frontend
docker tag frontend:latest $FRONTEND_ECR:latest
docker push $FRONTEND_ECR:latest
