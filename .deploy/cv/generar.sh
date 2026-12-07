#!/bin/bash
# Regenera el CV en PDF: edita cv.html y ejecuta este script (necesita Google Chrome o Chromium)
cd "$(dirname "$0")"
B=$(command -v google-chrome || command -v chromium)
"$B" --headless=new --disable-gpu --no-sandbox --no-pdf-header-footer --virtual-time-budget=4000 \
  --print-to-pdf=../../cv/Antonio-Martin-Sosa-CV.pdf "file://$PWD/cv.html" && echo "PDF generado en cv/Antonio-Martin-Sosa-CV.pdf"
