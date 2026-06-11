#!/usr/bin/env bash
# greet.sh — print a friendly greeting.
# Usage: ./greet.sh [name]
set -euo pipefail

name="${1:-world}"
echo "Hello, ${name}!"
