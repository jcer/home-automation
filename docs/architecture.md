# Arkitektur och utbyggnadsplan

Kontrollerad och dokumenterad: 2026-07-25.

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

### Zigbee — pragmatiskt alternativ

Zigbee är moget, energisnålt och har fortfarande ett stort utbud av sensorer
och pluggar. ZHA ger lokal drift och stöd för många koordinatorer. Nätet
behöver nätdrivna Zigbee-routerenheter för större räckvidd.

Zigbee betraktas inte som ett utfasat protokoll: Zigbee 4.0 publicerades 2025.
Samtidigt är Matter/Thread den tydliga tillväxtvägen och ska därför inte
avfärdas. För detta projekt betyder det att Zigbee väljs när den konkreta
batterisensorn ger bättre lokal funktion, pris eller tillgänglighet — inte för
att alla framtida enheter måste vara Zigbee.

### WiFi-lokal — komplement

Shelly och ESPHome passar för nätdrivna enheter och egen elektronik. WiFi ska
användas där lokal API/MQTT/ESPHome finns, inte som synonym för molnprodukter.

### Matter/Thread — införs vid konkret behov

Matter är ett öppet applikationsprotokoll och Thread är dess möjliga lågeffekts-
transport. Thread kräver Border Router. Home Assistant i Docker kräver separat
Matter Server-container och rätt nätverkskonfiguration. Börja därför inte med
Thread för en funktion som redan fungerar bättre via Zigbee eller lokal WiFi.

Home Assistant Connect ZBT-2 ska dedikeras till Zigbee i första fasen. Vid
framtida Thread-behov används en separat radio, eftersom Zigbee och Thread inte
bör köras som multiprotokoll på samma adapter för kritisk drift.

## Beslutspunkt innan radioköp

Installera först Home Assistant Container, backup och lokal åtkomst. Inventera
därefter den faktiska sensorn och kontrollera tre saker innan koordinator köps:

1. Fungerar enheten lokalt i Home Assistant utan leverantörsmoln?
2. Är batteritid, räckvidd och utomhusplacering tillräckliga?
3. Finns en rimlig reservprodukt om modellen utgår?

Om ThirdReality-jordfukt och Sonoff-klimatsensor fortfarande är valen är
Zigbee + ZHA rimligt för första versionen. Om motsvarande Matter/Thread- eller
ESPHome/BLE-lösning ger bättre lokal funktion väljs den i stället. Bevattnings-
automationerna ska bara använda Home Assistant-entiteter och påverkas därför
inte av protokollvalet.

## Prioriterad utbyggnad

1. Home Assistant Container, backup och Tailscale.
2. Verifiera lokal åtkomst, nätverk och USB-passthrough.
3. Välj radio efter faktisk sensorinventering: ZBT-2 + ZHA, eller separat
   Thread-radio/Matter Server om det finns ett konkret behov.
4. Shelly Outdoor Plug och manuell pumptest.
5. ThirdReality-jordfukt och Sonoff-klimatsensor, om de klarar beslutspunkten.
6. Tidsstyrd automation med paus och hård tidsgräns.
7. Läckagesensor, vattennivåsensor och larm.
8. Kalibrerad jordfuktsstyrning med hysteres och cooldown.
9. ESPHome för egna ljus-, nivå- och specialsensorer.

Plejd-belysningen lämnas orörd. En eventuell Home Assistant-integration är
senare ett integrationsprojekt, inte ett skäl att byta fungerande belysning.

## Referenser

- [Home Assistant ZHA](https://www.home-assistant.io/integrations/zha/)
- [Home Assistant Matter](https://www.home-assistant.io/integrations/matter/)
- [Home Assistant Connect ZBT-2](https://www.home-assistant.io/connect/zbt-2)
- [Home Assistant Thread](https://www.home-assistant.io/integrations/thread/)
