#!/bin/bash

# Configuration
IMAGE_NAME="axum1"
REGISTRY="${1:-khai1234sd}" # Using your Docker Hub username
TAG="${2:-latest}"

# Full image path
FULL_IMAGE_NAME="${REGISTRY}/${IMAGE_NAME}:${TAG}"

echo "Building Docker image: ${FULL_IMAGE_NAME}..."

# Build the image
docker build -t "${IMAGE_NAME}" .

# Tag the image for the registry
docker tag "${IMAGE_NAME}" "${FULL_IMAGE_NAME}"

echo "Pushing Docker image: ${FULL_IMAGE_NAME}..."

# Push the image
docker push "${FULL_IMAGE_NAME}"

echo "Done!"
