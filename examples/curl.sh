#!/usr/bin/env bash
set -euo pipefail

# 1. Search the public startup database by investor (free, no API key)
curl -s "https://unicornscreener.vc/api/v1/startups/search?investor=Accel" | head -c 500
echo ""

# 2. Fetch a structured startup profile by domain
curl -s "https://unicornscreener.vc/api/v1/startups/profile?domain=workos.com" | head -c 500
echo ""

# 3. Look up an existing 100-point Unicorn Score by company name (free, no API key)
curl -s "https://unicornscreener.vc/api/agent/lookup?name=Stripe" | head -c 500
echo ""
