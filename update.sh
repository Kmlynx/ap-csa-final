#!/bin/bash
# Push the latest version of the study site live to https://kmlynx.github.io/ap-csa-final/
# Usage: bash ~/Documents/ap-csa-final-site/update.sh
set -e
cd "$(dirname "$0")"
cp ~/Documents/ap-csa-semester1-study-site.html index.html
if git diff --quiet index.html 2>/dev/null; then
  echo "No changes — site is already up to date."
  exit 0
fi
git add index.html
git commit -m "Update study site" -m "Generated with Devin (https://devin.ai)" --quiet
git push --quiet
echo "Pushed — live at https://kmlynx.github.io/ap-csa-final/ in about a minute."
