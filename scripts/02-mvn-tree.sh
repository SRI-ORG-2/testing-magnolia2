#!/usr/bin/env bash
set -eu

SETTINGS_FILE="${1:-$HOME/.m2/settings.xml}"

mvn -s "$SETTINGS_FILE" \
  -DoutputFile=results/mvn-dependency-tree.txt \
  dependency:tree

cp pom.xml results/root-pom.xml
cp app/pom.xml results/app-pom.xml
