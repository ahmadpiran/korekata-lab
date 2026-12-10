#!/usr/bin/env bash
set -euo pipefail

for _ in $(seq 60); do docker info >/dev/null 2>&1 && break; sleep 2; done

tmp=$(mktemp -d)
gh release download --repo ahmadpiran/korekata-lab --pattern setup.sh --dir "$tmp"
bash "$tmp/setup.sh" --terminal-hook
rm -rf "$tmp"
