#!/bin/bash
set -euo pipefail
if [ $# -ne 1 ]; then
  echo "usage: smoke.sh <url>"
  exit 1
fi
code="$(curl -s -o /dev/null -w "%{http_code}" "$1")"
echo "status ${code}"
if [ "$code" != "200" ]; then
  echo "error: bad status"
  exit 1
fi
echo "ok"
