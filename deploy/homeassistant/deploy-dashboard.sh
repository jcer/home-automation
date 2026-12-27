#!/usr/bin/env bash
# Kopierar dashboarden till homelabben. YAML-dashboards läses om när sidan
# laddas om i webbläsaren, ingen omstart av Home Assistant behövs.
set -euo pipefail
cd "$(dirname "$0")"
scp -q dashboards/nosund.yaml homelab:/tmp/nosund.yaml
ssh homelab 'sudo -n install -o root -g root -m 644 /tmp/nosund.yaml /opt/homeassistant/config/dashboards/nosund.yaml && rm /tmp/nosund.yaml'
echo "Dashboard uppdaterad. Ladda om sidan (Ctrl+Shift+R)."
