#!/usr/bin/env bash
# rollback.sh VERSION: run an older version again. No build: the image is in the registry.
set -euo pipefail

version="${1:?usage: rollback.sh VERSION}"

cd ~/kitchen-deploy
sed -i "s/^API_VERSION=.*/API_VERSION=$version/" .env
docker compose pull api
docker compose up -d
echo "Rolled back to $version"