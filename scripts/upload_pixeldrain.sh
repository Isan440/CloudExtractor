#!/bin/bash

set -e

cd work/extracted

echo "=== Memeriksa hasil extract ==="

ITEM_COUNT=$(find . -mindepth 1 -maxdepth 1 | wc -l)

if [ "$ITEM_COUNT" -eq 0 ]; then
    echo "Folder hasil extract kosong!"
    exit 1
fi

TARGET=$(find . -mindepth 1 -maxdepth 1 | head -n 1)

if [ -f "$TARGET" ]; then
    echo "File ditemukan:"
    echo "$TARGET"

    FILE_TO_UPLOAD="$TARGET"

else
    echo "Folder ditemukan:"
    echo "$TARGET"

    echo "Membuat ZIP sementara..."

    zip -r upload.zip "$(basename "$TARGET")"

    FILE_TO_UPLOAD="upload.zip"
fi

echo "Upload ke Pixeldrain..."

curl \
    -T "$FILE_TO_UPLOAD" \
    -H "Authorization: Bearer $PIXELDRAIN_API_KEY" \
    https://pixeldrain.com/api/file
