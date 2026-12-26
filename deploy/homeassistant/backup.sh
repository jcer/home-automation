#!/usr/bin/env bash
# Daglig backup av Home Assistant-konfigurationen till krypterad molnlagring.
# Körs på homelabbet av cron. Se docs/homelab-installation.md.
#
# Måste köras som root: Home Assistants .storage ägs av root och är inte
# läsbar för vanliga användare. Använd användaren homelabs rclone-konfiguration:
#   sudo RCLONE_CONFIG=/home/homelab/.config/rclone/rclone.conf /opt/homeassistant/backup.sh
#
# Kräver en rclone-remote av typen crypt (standardnamn: ha-crypt) som pekar mot
# en mapp på privata Google Drive. Inga hemligheter hör hemma i den här filen.
set -euo pipefail

CONFIG_DIR="${HA_CONFIG_DIR:-/opt/homeassistant/config}"
REMOTE="${HA_BACKUP_REMOTE:-ha-crypt:}"
KEEP_DAYS="${HA_BACKUP_KEEP_DAYS:-30}"
STAMP="$(date +%Y%m%d-%H%M%S)"
TMP_DIR="$(mktemp -d)"
ARCHIVE="${TMP_DIR}/homeassistant-config-${STAMP}.tar.gz"
trap 'rm -rf "${TMP_DIR}"' EXIT

# Databasen (historik) och loggar utelämnas: den kopieras inte säkert medan
# Home Assistant kör, och historiken är inte nödvändig för en återställning.
# Konfiguration, .storage (enhets- och integrationsregister), secrets.yaml och
# custom_components ingår.
tar -czf "${ARCHIVE}" \
  --exclude='home-assistant_v2.db*' \
  --exclude='home-assistant.log*' \
  --exclude='deps' \
  --exclude='tts' \
  --exclude='backups' \
  -C "$(dirname "${CONFIG_DIR}")" "$(basename "${CONFIG_DIR}")"

rclone copy "${ARCHIVE}" "${REMOTE}" --quiet
rclone delete "${REMOTE}" --min-age "${KEEP_DAYS}d" --quiet

echo "Backup klar: $(basename "${ARCHIVE}") ($(du -h "${ARCHIVE}" | cut -f1))"
