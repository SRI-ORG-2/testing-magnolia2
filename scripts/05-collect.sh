#!/usr/bin/env bash
set -eu

env | sort | sed 's/=.*$/=REDACTED/' > results/env-redacted.txt || true
mvn -version > results/mvn-version.txt 2>&1 || true
trivy --version > results/trivy-version.txt 2>&1 || true

tar -czf repro-artifacts.tgz results
echo "Created repro-artifacts.tgz"
