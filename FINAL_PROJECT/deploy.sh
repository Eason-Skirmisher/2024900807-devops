#!/usr/bin/env bash
# deploy.sh VERSION: build the image of this commit, push it to Gitea, run it.
set -euo pipefail

version="${1:?usage: deploy.sh VERSION}"
image="localhost:3000/student/kitchen:$version"
build_dir=$(mktemp -d)

git clone --quiet http://localhost:3000/student/kitchen.git "$build_dir"
git -C "$build_dir" checkout --quiet "$version"
docker build -t "$image" "$build_dir"
docker push "$image"
rm -rf "$build_dir"

cd ~/kitchen-deploy
sed -i "s/^API_VERSION=.*/API_VERSION=$version/" .env
docker compose pull api
docker compose up -d
echo "Deployed $version"
