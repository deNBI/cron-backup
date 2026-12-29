#!/bin/bash
set -e
# Runs at container start; the MongoDB tools are built in the Dockerfile

# Export environment variables to container.env
declare -p | grep -E 'MONGODB_DB|MONGODB_HOST|MONGODB_USER|MONGODB_PASSWORD' > /container.env || true
echo "Environment was set"
