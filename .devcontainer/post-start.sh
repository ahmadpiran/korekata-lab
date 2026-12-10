#!/usr/bin/env bash
set -uo pipefail

mkdir -p ~/.korekata
korekata up --no-story >>~/.korekata/init.log 2>&1
