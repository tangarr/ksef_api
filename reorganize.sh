#!/bin/bash
#
# Reorganize freshly generated OpenAPI client files into src/include layout.
# Run this after regenerating code from ksef-openapi.json.
#
# Usage: ./reorganize.sh
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLIENT_DIR="$SCRIPT_DIR/client"
INCLUDE_DIR="$SCRIPT_DIR/include/ksef_api"
SRC_DIR="$SCRIPT_DIR/src"

if [ ! -d "$CLIENT_DIR" ]; then
    echo "Error: client/ directory not found. Run the OpenAPI generator first."
    exit 1
fi

mkdir -p "$INCLUDE_DIR" "$SRC_DIR"

# Move headers
echo "Moving headers to include/ksef_api/ ..."
mv "$CLIENT_DIR"/*.h "$INCLUDE_DIR/"

# Move sources
echo "Moving sources to src/ ..."
mv "$CLIENT_DIR"/*.cpp "$SRC_DIR/"

# Move CMake config template if regenerated
if [ -f "$CLIENT_DIR/Config.cmake.in" ]; then
    mv "$CLIENT_DIR/Config.cmake.in" "$SCRIPT_DIR/"
fi

# Remove leftover generated CMakeLists.txt and qmake file (we maintain our own)
rm -f "$CLIENT_DIR/CMakeLists.txt" "$CLIENT_DIR/client.pri"

# Remove client/ if empty
if [ -d "$CLIENT_DIR" ] && [ -z "$(ls -A "$CLIENT_DIR")" ]; then
    rmdir "$CLIENT_DIR"
    echo "Removed empty client/ directory."
fi

echo "Done. Files reorganized into include/ksef_api/ and src/."
