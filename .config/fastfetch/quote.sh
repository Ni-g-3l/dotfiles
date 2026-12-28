#!/bin/sh
# Inspiring quote when online; prints nothing when offline.
curl -fsS --max-time 2 https://zenquotes.io/api/random 2>/dev/null \
  | jq -r '.[0].q + " — " + .[0].a' 2>/dev/null
