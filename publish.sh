#!/bin/bash
# Usage: ./publish.sh https://github.com/<you>/<repo>.git
set -e
[ -z "$1" ] && { echo "Usage: ./publish.sh <github-repo-url>"; exit 1; }
git init -b main
git add .
git commit -m "Street Fighting Remastered"
git remote add origin "$1"
git push -u origin main
echo "Done! Now enable Pages: repo Settings > Pages > Deploy from branch > main / (root)"
