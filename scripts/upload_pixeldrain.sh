#!/bin/bash

set -e

cd work/extracted

echo "Mencari file ISO/PKG..."

FILE=$(find . \( -iname "*.iso" -o -iname "*.pkg" \) | head -n 1)

if [ -z "$FILE" ]; then
    echo "Tidak ditemukan file ISO atau PKG."
    exit 1
fi

echo "Mengupload: $FILE"

RESPONSE=$(curl -s \
  -H "Authorization: Bearer $PIXELDRAIN_API_KEY" \
  -T "$FILE" \
  https://pixeldrain.com/api/file)

echo "$RESPONSE"
