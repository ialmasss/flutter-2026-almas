#!/usr/bin/env bash
# lib/main.dart is the composition root: it is the one place allowed to create http.Client.
set -e

HTTP_VIOLATIONS=$(grep -rl "package:http" lib/ | grep -v -e "core/api" -e "_repository.dart" -e "lib/main.dart" || true)
UI_VIOLATIONS=$(grep -rl "package:flutter/material" lib/ | grep -e "_model.dart" -e "_repository.dart" -e "core/api" || true)

if [ -n "$HTTP_VIOLATIONS" ]; then
  echo "Layer violation (package:http found outside core/api or repositories):"
  echo "$HTTP_VIOLATIONS"
  exit 1
fi

if [ -n "$UI_VIOLATIONS" ]; then
  echo "Layer violation (package:flutter/material found in model, repository, or core/api):"
  echo "$UI_VIOLATIONS"
  exit 1
fi
