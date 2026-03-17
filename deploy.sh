#!/bin/bash

# Configuration
PROJECT_ID="axum-rust-1773777691" # Your current active project
REGION="asia-southeast1"
REPO="rust"

# Image Names
BACKEND_IMAGE="${REGION}-docker.pkg.dev/${PROJECT_ID}/${REPO}/backend:latest"
FRONTEND_IMAGE="${REGION}-docker.pkg.dev/${PROJECT_ID}/${REPO}/frontend:latest"

echo "Using Project: ${PROJECT_ID}"

# 1. Build and Push Backend
echo "Building and Pushing Backend..."
docker build -t "${BACKEND_IMAGE}" ./backend
docker push "${BACKEND_IMAGE}"

# 2. Build and Push Frontend
echo "Building and Pushing Frontend..."
docker build -t "${FRONTEND_IMAGE}" ./frontend
docker push "${FRONTEND_IMAGE}"

# 3. Deploy Backend to Cloud Run
echo "Deploying Backend to Cloud Run..."
gcloud run deploy backend \
  --image "${BACKEND_IMAGE}" \
  --region "${REGION}" \
  --platform managed \
  --allow-unauthenticated \
  --port 8080

# Get Backend URL
BACKEND_URL=$(gcloud run services describe backend --region "${REGION}" --format 'value(status.url)')
echo "Backend deployed at: ${BACKEND_URL}"

# 4. Deploy Frontend to Cloud Run (with Backend URL)
echo "Deploying Frontend to Cloud Run..."
gcloud run deploy frontend \
  --image "${FRONTEND_IMAGE}" \
  --region "${REGION}" \
  --platform managed \
  --allow-unauthenticated \
  --port 3000 \
  --set-env-vars "NEXT_PUBLIC_API_URL=${BACKEND_URL}"

echo "Deployment Complete!"
echo "Frontend URL: $(gcloud run services describe frontend --region "${REGION}" --format 'value(status.url)')"
