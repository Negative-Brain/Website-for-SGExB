#!/bin/bash

set -e

ENGINE_REPO="$GITHUB_REPOSITORY_OWNER/SGExB"
DOWNLOAD_DIR="release_assets"

echo "Fetching latest release from $ENGINE_REPO ..."

GITHUB_TOKEN=$ENGINE_TOKEN gh api "repos/$ENGINE_REPO/releases/latest" > release.json

TAG=$(jq -r '.tag_name' release.json)
NAME=$(jq -r '.name // .tag_name' release.json)

echo "Latest release: $TAG ($NAME)"

# Create download directory
rm -rf "$DOWNLOAD_DIR"
mkdir -p "$DOWNLOAD_DIR"
cd "$DOWNLOAD_DIR"

echo "Downloading assets..."

# Download all assets from the latest release
jq -r '.assets[].id' ../release.json | while read -r asset_id; do
  filename=$(jq -r --arg id "$asset_id" '.assets[] | select(.id == ($id|tonumber)) | .name' ../release.json)
  echo "  → $filename"

  GITHUB_TOKEN=$ENGINE_TOKEN gh api \
    -H "Accept: application/octet-stream" \
    "repos/$ENGINE_REPO/releases/assets/$asset_id" > "$filename"
done

cd ..
echo ""
echo "Done. Assets downloaded to: $DOWNLOAD_DIR/"
ls -lh "$DOWNLOAD_DIR"
