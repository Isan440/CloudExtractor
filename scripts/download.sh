#!/bin/bash

set -e

mkdir -p work
cd work

echo "Downloading..."

sudo apt-get update
sudo apt-get install -y python3-pip

pip3 install gdown

gdown "$DRIVE_URL"

echo "Download selesai"

ls -lh
