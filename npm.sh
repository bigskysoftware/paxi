#!/bin/bash
set -euo pipefail

if [ -z "${1:-}" ]; then
  echo "Usage: ./npm.sh <version>"
  echo "Example: ./npm.sh 0.0.1"
  exit 1
fi

VERSION="$1"

echo "Releasing @bigskysoftware/paxi-js v${VERSION}..."

# Generate package.json
cat > package.json <<EOF
{
  "name": "@bigskysoftware/paxi-js",
  "version": "${VERSION}",
  "description": "paxi.js - A Small DOM Morphing Companion for fixi.js",
  "main": "paxi.js",
  "files": [
    "paxi.js",
    "README.md"
  ],
  "repository": {
    "type": "git",
    "url": "https://github.com/bigskysoftware/paxi.git"
  },
  "author": "1cg",
  "license": "BSD-0",
  "keywords": [
    "paxi",
    "fixi",
    "htmx",
    "hypermedia",
    "morph",
    "dom",
    "html"
  ],
  "bugs": {
    "url": "https://github.com/bigskysoftware/paxi/issues"
  }
}
EOF

echo "Generated package.json for v${VERSION}"

# Publish to npm
npm publish --access public

# Clean up
rm package.json

echo "Published @bigskysoftware/paxi-js@${VERSION} to npm"