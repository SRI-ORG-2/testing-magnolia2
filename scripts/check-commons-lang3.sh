#!/usr/bin/env bash
set -eu

echo "Checking Maven tree..."
grep -n "org.apache.commons:commons-lang3" results/mvn-dependency-tree.txt || true

echo
echo "Checking Trivy text output..."
grep -n "commons-lang3" results/trivy-fs.txt || true

echo
echo "Checking Trivy JSON output..."
grep -n "commons-lang3" results/trivy-fs.json || true
