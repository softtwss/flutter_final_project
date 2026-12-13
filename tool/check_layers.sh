#!/usr/bin/env bash

set -euo pipefail

violations=$(grep -RInE \
  "package:http/" lib \
  --include="*.dart" \
  | grep -vE '^lib/core/api/|_repository\.dart:' \
  || true)

if [ -n "$violations" ]; then
    echo "$violations"
    exit 1
fi
