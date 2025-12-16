#!/bin/bash
cd terraform-ecs-webapp

terraform init
terraform apply -auto-approve \
  -var frontend_image=$FRONTEND_ECR:latest \
  -var backend_image=$BACKEND_ECR:latest
