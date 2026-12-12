#!/bin/sh
# Update the live page: copy the latest DeepLearning.html and push with the classroom account.
set -e
cd "$(dirname "$0")"
cp ../DeepLearning.html index.html
git add index.html 404.html theory code summary practice publish.sh
if git diff --cached --quiet; then echo "No changes."; exit 0; fi
git commit -m "Update page $(date +%Y-%m-%d)"
gh auth switch -h github.com -u DanielAguileraICAI
git push
gh auth switch -h github.com -u DforDaniel
echo "Live in about a minute: https://danielaguileraicai.github.io/deep-learning/"
