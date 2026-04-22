#!/usr/bin/env bash
set -eu

trivy fs --format json --output results/trivy-fs.json .
trivy fs . | tee results/trivy-fs.txt
