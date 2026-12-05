#!/bin/sh
# Package the extension for AMO. Only the files Firefox loads go in the zip.
set -e
cd "$(dirname "$0")"
out=save-to-curioflow.zip
rm -f "$out"
zip -qr "$out" manifest.json background.js popup.js popup.html options.js options.html shared.js styles.css icons LICENSE
echo "$out"
