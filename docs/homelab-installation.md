# Installation på homelabbet

## Målmiljö

Home Assistant körs som en separat Docker Container på hosten `homelab`.
Konfigurationen ligger på homelabbet under `/opt/homeassistant/config`.
Den här katalogen ska inte blandas med Git-repots dokumentation och får inte
committas eftersom Home Assistant kan innehålla hemligheter och tokens.

Stacken använder host-nätverk för lokal upptäckt, mDNS och framtida Matter-
stöd. Inga radioenheter skickas till containern innan en faktisk koordinator
har valts.

## Första installationen

Kopiera `deploy/homeassistant/compose.yaml` till `/opt/homeassistant/` på
homelabbet och kör:

```sh
sudo docker compose -f /opt/homeassistant/compose.yaml up -d
```

Home Assistant nås sedan på `http://homelab:8123` eller via homelabbets lokala
Tailscale-adress.

## Kontroll före hårdvara

1. Skapa administratör och kontrollera lokal åtkomst.
2. Kontrollera att `/opt/homeassistant/config` överlever omstart.
3. Dokumentera backup till en separat plats innan sensorer och automationer
   läggs till.
4. Välj därefter Zigbee-koordinator eller Thread/Matter-lösning.

Pumputtaget och pumpen ska inte anslutas förrän den manuella säkerhets-
provningen kan göras enligt `AGENTS.md`.

## Backup till krypterad Google Drive

Beslut 2026-12-26: daglig backup av `/opt/homeassistant/config` med `rclone crypt`
mot privata Google Drive. Filerna krypteras på homelabbet innan de lämnar det,
eftersom konfigurationen innehåller `secrets.yaml` och tokens. Databasen
(historik) och loggar ingår inte. Skriptet är `deploy/homeassistant/backup.sh`.

Engångsinställning (görs av Johan, inloggning hanteras inte av agenter):

1. På Fedora-datorn: `rclone authorize "drive" "eyJzY29wZSI6ImRyaXZlLmZpbGUifQ"`
   (scope `drive.file`, endast filer rclone själv skapar). Logga in med det
   privata kontot och kopiera token som skrivs ut.
2. På homelabbet: `rclone config`. Skapa remote `gdrive` (typ `drive`, scope
   `drive.file`, klistra in token vid "config_token"). Skapa remote `ha-crypt`
   (typ `crypt`) mot `gdrive:homelab-backup/homeassistant`, med eget lösenord
   och salt.
3. Spara lösenord och salt i lösenordshanteraren. Utan dem går backupen inte
   att läsa. De ligger även (obfuskerade) i `~/.config/rclone/rclone.conf`
   på homelabbet, som inte får committas.
4. Kopiera skriptet till `/opt/homeassistant/backup.sh`. Det måste köras som
   root, eftersom `.storage` i konfigurationen ägs av root. Kör det en gång
   för hand och kontrollera med `rclone ls ha-crypt:`:
   `sudo RCLONE_CONFIG=/home/homelab/.config/rclone/rclone.conf /opt/homeassistant/backup.sh`
5. Lägg raden i root-crontab (`sudo crontab -e`), utan att röra övriga
   cron-rader på maskinen (de tillhör andra tjänster):
   `30 3 * * * RCLONE_CONFIG=/home/homelab/.config/rclone/rclone.conf /opt/homeassistant/backup.sh >>/var/log/ha-backup.log 2>&1`
6. Testa återställning minst en gång: hämta med `rclone copy ha-crypt: /tmp/ha-test`
   och packa upp.

Behåller 30 dagars backuper (`HA_BACKUP_KEEP_DAYS`). Konfigurationen är cirka
50 MB före komprimering, så Drives gratisutrymme räcker.
