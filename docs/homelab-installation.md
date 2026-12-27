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

## HTTPS via Tailscale

Home Assistant nås med HTTPS på `https://homelab.<tailnet>.ts.net:8443`, bara
inom tailnetet. Port 443 på homelabbet används av en annan tjänst (Funnel) och
ska inte röras.

1. Kräver att HTTPS-certifikat är aktiverade i Tailscale-admin.
2. Starta proxyn på homelabbet:

   ```sh
   sudo tailscale serve --bg --https=8443 http://127.0.0.1:8123
   ```

3. Ställ in reverse proxy i Home Assistant: Inställningar, System, Nätverk,
   HTTP-server, Reverse proxy. Slå på "Trust X-Forwarded-For" och lägg till
   betrodda proxys `127.0.0.1/32` och `::1/128`. Från 2026.12 hanteras
   HTTP-inställningar i gränssnittet och ska inte stå i `configuration.yaml`
   (ett `http:`-block där ignoreras och ger en Repairs-varning).
4. Home Assistant startar om. Bekräfta ändringen i rutan som visas inom 5
   minuter, annars återställs den (symptom: `400: Bad Request` och felet "not
   set-up for reverse proxies" i loggen).

Port 8123 lyssnar fortfarande på alla gränssnitt och är nåbar i klartext på
LAN. Begränsning återstår.

## Uppdatera Home Assistant

1. Kör backupen (`backup.sh`, se nedan) och läs releasenoterna.
2. Byt bildtagg i `/opt/homeassistant/compose.yaml` (behåll en kopia av gamla
   filen) och kör `sudo docker compose pull && sudo docker compose up -d`.
3. Kontrollera loggen och att Plejd och övriga integrationer kommer tillbaka.

Uppdaterad 2026-12-26 från 2026.7.2 till 2026.12.2 efter säkerhetsfix för
orjson ([blogginlägg](https://www.home-assistant.io/blog/2026/12/11/critical-security-update-in-home-assistant-2026-12-2/)).

## Tema och dashboard

Utseendet versioneras i repot:

- `deploy/homeassistant/themes/waye.yaml`: temat "Waye", med ljust och mörkt
  läge utifrån skrivbordspaletten (`~/.local/share/waye/palette.conf`).
- `deploy/homeassistant/dashboards/nosund.yaml`: dashboarden "Nösund" med
  Mushroom-kort per område.

Kräver Mushroom (installeras via Marketplace i Home Assistant). Tema:

1. Kopiera filen till `/opt/homeassistant/config/themes/waye/waye.yaml` (en
   egen mapp, så att Mushroom Themes inte skriver över den vid uppdatering).
2. Kör åtgärden `frontend.reload_themes` (Utvecklarverktyg, Åtgärder). Sidan
   måste laddas om efter ändringar, annars ligger det gamla temat kvar.
3. Välj "Waye" under Profil, Tema, med läget på Auto.

Dashboard: sedan 2026-12-27 körs "Nösund" i YAML-läge och hämtas från
`/opt/homeassistant/config/dashboards/nosund.yaml` (satt i `configuration.yaml`
under `lovelace:`, utan `mode:` på toppnivån, som är borttaget i 2026.12).
Uppdatera genom att köra `deploy/homeassistant/deploy-dashboard.sh` och ladda om
sidan. Dashboarden går inte längre att redigera i gränssnittet. Den gamla
UI-dashboarden och en kopia av `configuration.yaml` finns i
`/opt/homeassistant/backup-dashboard-20261227`.

Att tänka på:

- Mushroom hämtar färgen för tända lampor från `mush-rgb-state-light` (en
  RGB-trippel, inte hex). Temats vanliga färgvariabler styr den inte.
- Mushroom Themes (från Marketplace) ändrar bara former och skuggor, inte
  färger.

## Panasonic Comfort Cloud (Nösund)

Beslut 2026-12-26, se `docs/luftvarmepump-nosund.md`. Integrationen
`panasonic_cc` (sockless-coding) är installerad manuellt, utan HACS, i
`/opt/homeassistant/config/custom_components/panasonic_cc`. Version 2026.11.1
installerades 2026-12-27 från GitHub-taggen. Den uppdateras inte av sig själv.

Installera eller uppdatera på homelabben:

```sh
cd /tmp && curl -fsSL https://github.com/sockless-coding/panasonic_cc/archive/refs/tags/<version>.tar.gz | tar xz
sudo cp -r panasonic_cc-<version>/custom_components/panasonic_cc /opt/homeassistant/config/custom_components/
sudo docker restart homeassistant
```

Inloggning görs av Johan (agenter hanterar inte inloggningar): Inställningar,
Enheter och tjänster, Lägg till integration, "Panasonic Comfort Cloud".
README rekommenderar ett separat Panasonic-konto, delat via Meny, Delning av
enheter i appen. Johan använde i stället sitt eget konto 2026-12-27. Då kan
mobilappen loggas ut ibland. ID:t är kontots e-postadress, inte enhetsnamnet.
Försök inte logga in upprepat, kontot kan spärras (två felaktiga försök
2026-12-27 gav `invalid_user_password`). Entiteter: `climate.vardagsrum_nosund_1`,
`sensor.vardagsrum_nosund_1_inside_temperature`, `sensor.vardagsrum_nosund_1_outside_temperature`
samt switchar för bland annat nanoe, ECONAVI och Weekly Timer.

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
