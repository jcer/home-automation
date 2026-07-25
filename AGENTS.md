# AGENTS.md

## Projekt

Detta repository dokumenterar och kommer att innehålla konfiguration för ett
egenbyggt, lokalt styrt dropbevattningssystem som är första byggstenen i ett
öppet smart hem.

### Todoist

Repo-projektet i Todoist heter: `home-automation ⚙️`.

Ägaren använder Fedora/Hyprland och ett Tailscale-baserat homelab med Docker.
Home Assistant används ännu inte, men ska införas som nav. Befintlig Plejd-
belysning behålls tills vidare och ska inte vara grund för nya inköp.

## Mål och principer

- Lokal kontroll först; ingen funktion får kräva Tuya-, Nedis- eller annat
  leverantörsmoln.
- Öppna standarder och öppna projekt prioriteras: Home Assistant, Zigbee,
  Matter/Thread, MQTT och ESPHome.
- Köp ska kunna återanvändas när systemet växer från en kruka till flera.
- Dokumentera datum, modellbeteckning, inköpsställe och om priset är verifierat
  eller uppskattat.
- Säkerhet går före automation: pumpen ska ha maximal körtid, pausfunktion och
  framtida skydd mot tom tank och vattenläckage.

## Beslutad grundarkitektur

1. Home Assistant Container i Docker på befintligt homelab.
2. ZHA som första Zigbee-implementation.
3. Home Assistant Connect ZBT-2 som Zigbee-koordinator.
4. Zigbee som primärt protokoll för batterisensorer och pluggar.
5. Lokal WiFi via Shelly och ESPHome för nätanslutna eller egenbyggda enheter.
6. Matter/Thread införs senare när en konkret produkt motiverar separat Thread-
   infrastruktur.
7. Plejd begränsas till befintlig belysning och byggs inte ut med nya inköp.

## Första systemet

- Pump: Meec Tools fontänpump 15 l/min, 18 W, Jula art. 015271.
- Slang: Biltema droppslang 1/2\", 15 m, art. 14-5001.
- Tank: Biltema livsmedelsgodkänd rektangulär 10-litersbalja,
  art. 2000053431.
- Kruka: Hard Head 13 liter, diameter 30 cm, Jula art. 022551.
- Lecakulor: Hasselfors Garden 10 liter, Jula art. 027792.
- Pumpstyrning: Shelly Outdoor Plug S Gen3, IP44, lokal WiFi/MQTT/Matter.
- Jordfukt: ThirdReality Soil Moisture Sensor Gen2, P1SMS1B-EU.
- Luftklimat: Sonoff SNZB-02P.

## Säkerhetsregler

- 230 V och vatten ska hållas fysiskt separerade.
- Använd jordfelsbrytare och en utomhusklassad lösning där miljön kräver det.
- Pumpen får aldrig kunna gå obegränsat; behåll alltid en hård avstängning.
- Ändra inte automationer så att pumpen kan starta utan pausvillkor och
  säkerhetsavstängning.
- Efter hårdvaruändringar ska manuell provkörning, läckagekontroll och kontroll
  av pumpens faktiska vattenflöde göras innan schemaautomation aktiveras.

## Dokumentationsregler

- Huvuddokumentation finns i `docs/`.
- Ändra inte inköpsbeslut utan att dokumentera alternativ och skäl.
- Priser och lagerstatus är tidsberoende. Ange alltid kontrolldatum.
- Konfigurationsfiler ska innehålla platshållare för entity IDs om installationen
  inte ännu finns.
- Hemliga värden, tokens och privata Tailscale-adresser får aldrig committas.

## Rekommenderad arbetsordning

1. Installera Home Assistant Container och säkerhetskopiering.
2. Anslut ZBT-2 med USB-förlängning och konfigurera ZHA.
3. Lägg till Shelly-pluggen och kör pumpen manuellt.
4. Lägg till jordfukt- och klimatsensor.
5. Kalibrera jordfuktsvärden mot den aktuella jordblandningen.
6. Aktivera tidsstyrning med paus och säkerhetsavstängning.
7. Lägg till vattennivå, läckage och därefter behovsstyrd bevattning.
