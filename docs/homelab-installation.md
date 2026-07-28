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
