#!/usr/bin/env bash
set -eu

SETTINGS_FILE="${1:-$HOME/.m2/settings.xml}"

mvn -s "$SETTINGS_FILE" dependency:go-offline \
  | tee results/mvn-go-offline.txt
