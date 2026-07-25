# Arkitektur och utbyggnadsplan

Kontrollerad och dokumenterad: 2026-07-24.

## Vision

Home Assistant ska vara lokalt nav för ett smart hem där ägaren kontrollerar
enheter, automationer och data. Leverantörsmoln ska inte vara en teknisk
förutsättning.

## Lager

```text
Home Assistant Container
├── ZHA ───────── Zigbee-enheter
├── Shelly/MQTT ─ lokala WiFi-enheter
├── ESPHome ───── egenbyggda sensorer och Bluetooth-proxyer
└── Matter Server ─ senare, för Matter över WiFi/Thread
```

Home Assistant Container körs på det befintliga Docker-homelabbet. Använd
host-nätverk för att förenkla mDNS och Matter när det införs. USB-radio ska
vidarebefordras till containern och placeras på USB-förlängningskabel, inte
direkt intill serverns USB 3-portar.

## Protokollstrategi

### Zigbee — förstahandsval

Zigbee är moget, energisnålt och har ett stort utbud av sensorer och pluggar.
ZHA ger lokal drift och stöd för många koordinatorer. Nätet behöver
nätdrivna Zigbee-routerenheter för större räckvidd.

### WiFi-lokal — komplement

Shelly och ESPHome passar för nätdrivna enheter och egen elektronik. WiFi ska
användas där lokal API/MQTT/ESPHome finns, inte som synonym för molnprodukter.

### Matter/Thread — senare

Matter är ett öppet applikationsprotokoll och Thread är dess möjliga lågeffekts-
transport. Thread kräver Border Router. Home Assistant i Docker kräver separat
Matter Server-container och rätt nätverkskonfiguration. Börja därför inte med
Thread för en funktion som redan fungerar bättre via Zigbee eller lokal WiFi.

Home Assistant Connect ZBT-2 ska dedikeras till Zigbee i första fasen. Vid
framtida Thread-behov används en separat radio, eftersom Zigbee och Thread inte
bör köras som multiprotokoll på samma adapter för kritisk drift.

## Prioriterad utbyggnad

1. Home Assistant Container, backup och Tailscale.
2. ZBT-2 + ZHA.
3. Shelly Outdoor Plug och manuell pumptest.
4. ThirdReality-jordfukt och Sonoff-klimatsensor.
5. Tidsstyrd automation med paus och hård tidsgräns.
6. Läckagesensor, vattennivåsensor och larm.
7. Kalibrerad jordfuktsstyrning med hysteres och cooldown.
8. ESPHome för egna ljus-, nivå- och specialsensorer.
9. Separat Thread/Matter-radio vid konkret behov.

Plejd-belysningen lämnas orörd. En eventuell Home Assistant-integration är
senare ett integrationsprojekt, inte ett skäl att byta fungerande belysning.

## Referenser

- [Home Assistant ZHA](https://www.home-assistant.io/integrations/zha/)
- [Home Assistant Matter](https://www.home-assistant.io/integrations/matter/)
- [Home Assistant Connect ZBT-2](https://www.home-assistant.io/connect/zbt-2)
- [Home Assistant Thread](https://www.home-assistant.io/integrations/thread/)

