#!/usr/bin/env bash
# Swaps the New Year images for the regular ones kept in assets/plain.
# Safe to run more than once: does nothing when assets/plain is gone.
set -euo pipefail

if [ ! -d assets/plain ]; then
  echo "Regular theme is already on, nothing to do."
  exit 0
fi

cp assets/plain/*.svg assets/
git rm -rq assets/plain
git add assets
echo "Switched to the regular theme."
