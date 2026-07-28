# Inköpslista och produktbeslut

Priser och lagerstatus kontrollerades 2026-07-24. Priser är därför ögonblicks-
bilder och kan ändras. Protokollvalet omprövas efter att Home Assistant är
installerat och de faktiska sensorerna har verifierats.

## Bevattningsdel

| Del | Modell/artikel | Inköpsställe | Pris/status |
|---|---|---|---|
| Pump | Meec Tools 15 l/min, 18 W, 015271 | Jula | 399 kr, verifierat |
| Droppslang | 1/2\", 15 m, 14-5001 | Biltema | 119 kr, verifierat |
| Tank | 10 l livsmedelsgodkänd balja, 2000053431 | Biltema | cirka 40–60 kr, uppskattning |
| Kruka | Hard Head 13 l, 022551 | Jula | 99 kr, verifierat |
| Lecakulor | Hasselfors Garden 10 l, 027792 | Jula | 39,90 kr, verifierat |

## Smart hem

| Funktion | Produkt | Inköpsställe | Pris/status |
|---|---|---|---|
| Zigbee-koordinator | Home Assistant Connect ZBT-2 | Inet | 519 kr, i lager vid kontroll; köp först efter protokollbeslut |
| Budget-koordinator | Sonoff ZBDongle-E | StyraHem | 279 kr kampanj, i lager vid kontroll |
| Pumpstyrning | Shelly Outdoor Plug S Gen3, SOPSG3-M | Kjell & Company | 399 kr, i lager vid kontroll |
| Jordfukt | ThirdReality Soil Moisture Sensor Gen2, P1SMS1B-EU | Inet | 279 kr, i lager vid kontroll |
| Lufttemperatur/fukt | Sonoff SNZB-02P | StyraHem | 149 kr kampanj |

## Alternativ och avgränsningar

### Zigbee kontra Matter/Thread

Zigbee är inte bortvalt eller utfasat, men koordinatorn ska inte köpas enbart
för att följa en tidigare arkitekturtext. Zigbee är fortsatt ett rimligt val
för de listade batterisensorerna. Matter/Thread är ett alternativ när en
konkret sensor eller annan enhet ger bättre lokal funktion och tillgänglighet.
Thread kräver Border Router och Matter i Container-installationen kräver en
separat Matter Server-container, vilket gör det till ett större första steg.

### IKEA GRILLPLATS

GRILLPLATS är Matter över Thread men kräver Thread Border Router. Den är inte
förstahandsval för pumpen eftersom Shelly-lösningen ger lokal WiFi/MQTT, IP44
och inga ytterligare Thread-komponenter.

### Nedis SmartLife

Nedis SmartLife väljs bort för nya funktioner eftersom den ursprungliga
lösningen är Tuya-baserad och inte passar kravet på molnfri lokal kontroll.

### Xiaomi Mi Flora

Mi Flora är ett möjligt lokalt Bluetooth-alternativ med jordfuktighet,
temperatur, ljus och näringsvärde. Home Assistant har stöd via Xiaomi BLE,
men räckvidden kan kräva ESPHome Bluetooth-proxy. Den är därför ett alternativ,
inte huvudvalet.

## Framtida ljussensor

En öppen egenbyggd lösning kan använda ESPHome med en BH1750 eller VEML7700:

- Waveshare ESP32-C3-Zero-M hos Electrokit: 92 kr vid kontroll.
- BH1750/VEML7700: pris ej verifierat i denna dokumentation.

## Källor

- [Home Assistant Connect ZBT-2 hos Inet](https://www.inet.se/produkt/8310220/home-assistant-connect-zbt-2)
- [Meec Tools fontänpump 15 l/min 18 W hos Jula](https://www.jula.se/catalog/bygg-och-farg/badrum-och-vvs/vattenpumpar/tradgardspumpar/fontanpump-015271/)
- [Anslut digital utomhustimer IP44, art. 006248 hos Jula](https://www.jula.se/catalog/el-och-belysning/elinstallation/belysningstillbehor/timers/digital-utomhustimer-006248/)
- [Sonoff ZBDongle-E hos StyraHem](https://www.styrahem.se/p/778/zigbee-30-threadmatter-usb-sticka-sonoff-zbdongle-e)
- [Shelly Outdoor Plug S Gen3 hos Kjell](https://www.kjell.com/se/produkter/smarta-hem/fjarrstrombrytare/fjarrstrombrytare-for-utomhusbruk/shelly-outdoor-plug-s-gen3-smart-utomhuskontakt-mocha-p52283)
- [ThirdReality jordfuktighetssensor hos Inet](https://www.inet.se/produkt/8310269/thirdreality-jordfuktighetssensor-gen2)
- [Xiaomi BLE i Home Assistant](https://www.home-assistant.io/integrations/xiaomi_ble)
- [ESP32-C3-Zero-M hos Electrokit](https://www.electrokit.com/esp32-c3-utvecklingskort-with-headers)
