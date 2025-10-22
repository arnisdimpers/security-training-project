#!/bin/bash

# This script tears down the development environment by removing resources created during setup.

# Remove Docker containers and images
docker-compose down
docker system prune -f

# Remove Kubernetes resources
kubectl delete -f infra/k8s/base/deployment.yaml
kubectl delete -f infra/k8s/base/service.yaml

# Destroy Terraform-managed infrastructure
cd infra/terraform
terraform destroy -auto-approve

# Clean up local files
rm -rf labs/java-service/target
rm -rf labs/python-service/__pycache__
rm -rf labs/go-service/bin

echo "Teardown completed successfully."