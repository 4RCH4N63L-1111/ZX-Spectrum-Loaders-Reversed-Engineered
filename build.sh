#!/usr/bin/env bash
# Build the PDF from src/loaders.html with headless Chromium, and zip the HTML source for download.
set -eu
cd "$(dirname "$0")"
OUT=ZX-Spectrum-Loaders-Reverse-Engineered.pdf
BROWSER=$(command -v chromium || command -v google-chrome-stable || command -v google-chrome)
"$BROWSER" --headless --disable-gpu --no-sandbox --no-pdf-header-footer --print-to-pdf="$PWD/$OUT" "file://$PWD/src/loaders.html" 2>/dev/null
rm -f ZX-Spectrum-Loaders-Reverse-Engineered-html.zip
zip -qr ZX-Spectrum-Loaders-Reverse-Engineered-html.zip src assets
echo "built $OUT and ZX-Spectrum-Loaders-Reverse-Engineered-html.zip"
