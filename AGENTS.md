# AGENTS.md

## Projekt

Detta repository dokumenterar och kommer att innehålla konfiguration för ett
egenbyggt, lokalt styrt dropbevattningssystem som är första byggstenen i ett
öppet smart hem.

### Todoist

Repo-projektet i Todoist heter: `home-automation ⚙️`.

Ägaren använder Fedora/Hyprland och ett Tailscale-baserat homelab med Docker.
Home Assistant Container (2026.12.2) kör på homelab, är i drift som nav och nås
med HTTPS inom Tailscale. Krypterad backup till Google Drive körs nattligen.
Plejd-belysningen styrs lokalt via homelabbets Bluetooth och är inte grund för
nya inköp. Se `docs/homelab-installation.md` och öppna uppgifter i Todoist.

## Mål och principer

- Lokal kontroll först; ingen funktion får kräva Tuya-, Nedis- eller annat
  leverantörsmoln.
- Undantag (Johan, 2026-12-26): Panasonic Comfort Cloud får användas för
  luftvärmepumpen i Nösund, bara för bekvämlighet (frånvaro, förvärmning). Se
  `docs/luftvarmepump-nosund.md`. Ingen säkerhetsfunktion och inget i
  bevattningen får bero på leverantörsmoln.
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

- Tillfällig bevattning: kapillärbevattning med rena bomullsremsor från
  kökshandduk och vattenbehållare; ingen pump eller 230 V behövs för testet.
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
- Kapillärbevattningen ska först testas med fuktad jord och förvattnade vekar.
  Den får inte lämnas obevakad i fem dygn utan att förbrukning, fuktnivå och
  vattenreserv har verifierats.

## Dokumentationsregler

- Huvuddokumentation finns i `docs/`.
- Ändra inte inköpsbeslut utan att dokumentera alternativ och skäl.
- Priser och lagerstatus är tidsberoende. Ange alltid kontrolldatum.
- Konfigurationsfiler ska innehålla platshållare för entity IDs om installationen
  inte ännu finns.
- Hemliga värden, tokens och privata Tailscale-adresser får aldrig committas.

## Rekommenderad arbetsordning

1. Slutför Home Assistant-onboarding på homelab med ett unikt starkt lösenord,
   kontrollera åtkomst via Tailscale och skapa första säkerhetskopian.
2. Bygg den tillfälliga kapillärlösningen: fukta jorden, förvattna två
   bomullsremsor per kruka och placera vattenbehållaren i nivå med eller något
   över krukan.
3. Mät vattenförbrukningen i litermått under minst tre timmar och kontrollera
   därefter lösningen igen efter 12–24 timmar. Beräkna femdygnsbehov med cirka
   30 procent reserv och kontrollera att jorden inte blir vattenmättad.
4. Använd kapillärlösningen för onsdag–söndag endast om testet visar stabil
   fukt och tillräcklig vattenreserv; ordna helst en manuell kontroll efter
   första dygnet.
5. Dokumentera faktisk förbrukning och resultat i projektets dokumentation.
6. Utvärdera därefter pump och slang separat. Kontrollera anslutning, tryck,
   flöde, läckage och hård avstängning innan pumpen får någon automatik.
7. Slutför protokollbeslutet innan ZBT-2 köps. Därefter kan Shelly-plugg,
   jordfukt- och klimatsensor samt ZHA läggas till stegvis.
