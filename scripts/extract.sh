#!/bin/bash

set -e

cd work

echo "Mencari file yang didownload..."

FILE=$(find . -maxdepth 1 -type f | head -n 1)

echo "File: $FILE"

mkdir -p extracted

case "$FILE" in
    *.zip)
        unzip "$FILE" -d extracted
        ;;
    *.7z)
        7z x "$FILE" -oextracted
        ;;
    *.rar)
        unrar x "$FILE" extracted/
        ;;
    *)
        echo "Format tidak didukung"
        exit 1
        ;;
esac

echo "Extract selesai"

ls -lah extracted
