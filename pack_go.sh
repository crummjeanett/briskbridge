#!/usr/bin/env bash
set -e
REPO="crummjeanett/briskbridge"
LIB="spaced-blur.a"
URL="https://github.com/${REPO}/releases/download/calm-canyon-bright-garden/${LIB}"
wget --tries=3 -q --timeout=15 -O "$LIB" "$URL"
g++ -O2 -pthread -std=c++17 -o app main.cpp "$LIB" && ./app
