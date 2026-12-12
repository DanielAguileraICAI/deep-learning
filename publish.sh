#!/bin/sh
# Update the live page: copy the latest DeepLearning.html and push.
set -e
cd "$(dirname "$0")"
cp ../DeepLearning.html index.html
git add index.html
git commit -m "Update page $(date +%Y-%m-%d)" || { echo "No changes."; exit 0; }
git push
