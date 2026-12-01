#!/usr/bin/env bash
# TikTok Post API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./post_info.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/tiktok/post/info" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.tiktok.com/@oddanimalspecimens/video/7198206283571285294
