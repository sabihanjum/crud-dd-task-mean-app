#!/bin/sh
# Helper script to run on the remote VM (optional)
set -e
PROJECT_DIR=~/crud-dd-task
if [ ! -f "$PROJECT_DIR/docker-compose.prod.yml" ]; then
  echo "Production compose file not found at $PROJECT_DIR/docker-compose.prod.yml"
  exit 1
fi
cd $PROJECT_DIR
docker compose pull || true
docker compose up -d --remove-orphans
echo "Deployed successfully."
