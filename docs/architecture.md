# Arkitektur och utbyggnadsplan

Kontrollerad och dokumenterad: 2026-08-05.

## Vision

Home Assistant ska vara lokalt nav för ett smart hem där ägaren kontrollerar
enheter, automationer och data. Leverantörsmoln ska inte vara en teknisk
förutsättning.

## Mediaspelare till projektor

Den nyinköpta projektorn är en Andersson PDX-L3000. Den har Full HD-upplösning
(1920 × 1080), stöd för avkodning av 4K, 400 ANSI lumen, Linux TV 5.2,
och trådlös display. Den har Netflix, Prime Video och YouTube integrerat,
Wi-Fi på 2,4/5 GHz, Bluetooth 5.0, HDMI, USB-A och 3,5 mm ljudutgång.
Projektorn har LED-ljuskälla, 120 W effektförbrukning, 19 V/6,32 A matning och
inbyggda högtalare på 2 × 5 W. Specifikationerna dokumenterades 2026-08-03.

Kontrollerat på nätverket 2026-12-27: projektorn kör NetRange och annonserar
ingen Chromecast, trots att återförsäljarna anger det. Casting från mobil
misslyckades. Den stöder DIAL, och Netflix-appens status går att läsa lokalt.
Google Cast i Home Assistant kan därför inte användas mot projektorn själv.

Förslag 2026-12-27, ej beslutat: Google TV Streamer i HDMI-porten. I uterummet
används nästan bara streamingtjänster och ibland webb.

- Skäl: appar för streamingtjänsterna och styrning på det lokala nätet från
  Home Assistant (Android TV Remote och Google Cast).
- Bortvalt: Kodi/LibreELEC (dåligt stöd för streamingtjänster), Apple TV 4K
  (ingen webbläsare, ingen AirPlay från Android) och Nvidia Shield (äldre, dyr
  och onödig för Full HD).
- Före köp: låna hushållets befintliga Google TV Streamer en kväll och testa
  bild, HDMI-CEC, Wi-Fi i uterummet och styrning från Home Assistant.
- Pris: drygt 1 000 kr, uppskattat och inte kontrollerat.
- Saknas CEC-påslagning är en IR-sändare med ESPHome reserv. Bryt inte
  strömmen med smart plugg, fläkten kan behöva kyla ned projektorn.

Första verifieringen ska omfatta:

- casting från de telefoner/datorer som ska användas
- uppspelning av de aktuella streamingtjänsterna, särskilt Netflix
- lokala medier via USB-A eller nätverk
- ljud via inbyggda högtalare och 3,5 mm-utgång
- automatisk fokus/keystone, fjärrkontroll och eventuell HDMI-CEC
- stabilitet på det lokala Wi-Fi-nätet och standby-beteende

## Projektorduk

En manuell celexon Economy-projektorduk, 90 tum, 16:9, artikel 1090253, är
beställd 2026-08-05. Bildytan är 200 × 113 cm och kassetten är cirka 221 × 6 ×
6 cm. Vikten är cirka 9 kg.

Duken ska monteras framför ett fönster. Säljaren har bekräftat att den svarta
baksidan blockerar ljus som kommer bakifrån genom duken. Ljus som läcker runt
dukens sidor kan däremot behöva hanteras med persienn eller mörkläggningsgardin.

Monteringen planeras mot fönsterkarm eller bakomliggande träregel, inte direkt i
tunt foder eller takpanel. Det behövs en stabil, vågrät monteringsyta på minst
cirka 225–230 cm. Kassetten ska monteras helt i våg och duken måste kunna rullas
ned fritt framför fönstret. Den sneda takytan används därför inte som direkt
infästningsyta.

## DIY-bevattning för upp till fyra plantor

Första pumpanläggningen placeras i ett odlingstält i källaren och dimensioneras
för högst fyra plantor. Det är en inomhusinstallation med korta slangdragningar
och utan krav på utomhusklassad pumpstyrning. Vattenbehållaren ska stå stabilt
i en sekundär uppsamlingsbricka inne i eller direkt intill tältet.

Systemet byggs med separata lågspänningsdelar:

```text
12 V nätaggregat
        │
   säkring + ESPHome-styrning
        │
   12 V pump i tanken
        │
   filter → tryckregulator → 4 mm mikroslang → fyra droppunkter
```

Pumpen ska styras på 12 V DC av en ESPHome-nod med MOSFET eller lämpligt
DC-relä. Home Assistant får då lokal status, körtid och säkerhetslogik via
ESPHome utan att pumpens 230 V-sida behöver kopplas eller automatiseras.

Minimikrav för första versionen:

- 12 V pump med specificerad strömförbrukning och slanganslutning
- 12 V nätaggregat dimensionerat för pumpens maximala ström
- separat säkring på lågspänningssidan
- filter, tryckregulator och fyra individuella droppunkter
- flottörbrytare som torrkörningsskydd
- läckagesensor eller fuktindikering på golv/uppsamlingsbricka
- hård tidsgräns i ESPHome och Home Assistant

### Inköpta komponenter och specifikationer

StyraHem, order 114896, 2026-08-07, totalt 786 kr inklusive 59 kr frakt.
Uppgifterna är hämtade från StyraHems produktsidor 2026-12-26; något separat
PDF-datablad har inte hittats.

| Art.nr | Produkt | Pris | Specifikation |
|---|---|---|---|
| GR030 | Vattenpump 12 V | 449 kr | 12 V DC (DC-hona), normalt 2–3 A, max 60 W / 5 A, 5 l/min, 8 bar, IP67, 3 m slang 8 mm, anslutningar för 4 och 8 mm samt snabbkoppling |
| GR005 | Bevattningssystem, 25 enheter | 229 kr | 20 m slang Dn 7/4 mm, 25 droppmunstycken, 25 stödpinnar, 24 T-kopplingar, krananslutning. Ska inte köras kontinuerligt utan tidsstyras |
| GR020 | Tryckregulator 1,7 bar | 49 kr | 3/4" hona till 3/4" hane, reducerar till 1,7 bar (25 PSI) |

Planerat men ej köpt: flottörbrytare GR043 (79 kr, normalt öppen, 0–24 V, max
10 W, M12, kan monteras upside down för normalt sluten).

Slutsatser:

- Nätaggregat: stabiliserat 12 V DC, minst 6 A (pumpens max är 5 A) med
  skruvplint eller kontakt som passar pumpens DC-hona. Kontaktens storlek är
  inte angiven på produktsidan och ska kontrolleras mot pumpen.
- Pumpen ger upp till 8 bar, så tryckregulatorn GR020 krävs före droppslangen.
- ESP32-S3-Zero matas med 5 V via en liten buck-regulator från 12 V.
- Pumpens startström och beteende mot stängd slang är inte specificerade och
  ska observeras vid provkörning med litermått.

Vattenflöde mäts först genom kalibrerad körtid och uppmätt volym. En
flödesgivare kan läggas till senare om körtidsmätning inte ger tillräcklig
noggrannhet. Jordfuktighet mäts separat med en Home Assistant-kompatibel
sensor. Luftfuktighet och temperatur i tältet kan mätas med Sonoff-sensorn,
men den ska placeras skyddat från direkt kondens och stänk.

[Meec Tools fontänpump 015271](https://www.jula.se/catalog/bygg-och-farg/badrum-och-vvs/vattenpumpar/tradgardspumpar/fontanpump-015271/)
tillsammans med Biltemas 1/2-tums droppslang 14-5001 valdes bort som
huvudspår: pumpen är specificerad till 0,14 bar medan slangen anges för
1,5 bar arbetstryck, vilket gör kombinationen tryckmässigt inkompatibel.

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

### Utvärderade och bortvalda alternativ

- **IKEA GRILLPLATS** — Matter över Thread, men kräver en Thread Border
  Router. Inte förstahandsval för pumpstyrningen eftersom Shelly-lösningen
  ger lokal WiFi/MQTT, IP44-klassning och inga ytterligare
  Thread-komponenter.
- **Nedis SmartLife** — bortvald för nya funktioner eftersom den är
  Tuya-baserad och inte passar kravet på molnfri lokal kontroll.
- **Xiaomi Mi Flora** — möjligt lokalt Bluetooth-alternativ för jordfukt,
  temperatur, ljus och näringsvärde. Home Assistant har stöd via
  [Xiaomi BLE](https://www.home-assistant.io/integrations/xiaomi_ble), men
  räckvidden kan kräva en ESPHome Bluetooth-proxy. Alternativ, inte
  huvudval.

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
9. ESPHome för egna ljus-, nivå- och specialsensorer, t.ex. en BH1750 eller
   VEML7700 på ett Waveshare ESP32-C3-Zero-M.

Plejd-belysningen lämnas orörd. En eventuell Home Assistant-integration är
senare ett integrationsprojekt, inte ett skäl att byta fungerande belysning.

### Plejd i Home Assistant (utredning 2026-12-26)

Ingen officiell Plejd-integration finns. Rekommenderat om belysningen ska in i
Home Assistant är
[thomasloven/hass-plejd](https://github.com/thomasloven/hass-plejd), en
Bluetooth-integration (HACS eller manuellt i `custom_components`).

- **Lokalt efter start:** integrationen hämtar enhetslistan och
  Bluetooth-nycklarna från Plejd-molnet när den startar och loggar in med
  Plejd-kontot. Därefter går styrningen lokalt över Bluetooth. Plejd-molnet
  måste alltså vara uppe vid omstart av Home Assistant. Detta är ett smalt
  undantag från principen om lokal kontroll och ska godkännas av Johan innan
  integrationen införs.
- **Stöd:** lampor, dimmrar, reläer, knappar (som events), scener och TMR-01.
  Vridratten WRT-01 ger bara tryckhändelser, inte vridning. GWY-01 används inte
  av integrationen.
- **Maskinvara:** en ESPHome Bluetooth-proxy (`bluetooth_proxy` med
  `active: true`) inom räckhåll för Plejds mesh. Shelly-proxyer fungerar inte.
  Uppskattad kostnad för ett ESP32-kort 100–200 kr, ej prisverifierad.
- **Begränsningar:** varje nätanslutet Plejd-don tar bara en styrande
  anslutning åt gången, så med få sådana don kan Home Assistant och
  Plejd-appen eller GWY-01 inte styra samtidigt. Don som ligger för långt från
  varandra för att bilda ett mesh löses inte av en andra proxy utan kräver
  separata system i Plejd-appen. Efter uppdatering av Home Assistant kan
  knappar spamma händelser; åtgärden är att uppdatera firmware i Plejd-appen.
- **Bortvalt:** `icanos/hassio-plejd` (kräver Home Assistant OS och MQTT, stöder
  inte Bluetooth-proxy, vi kör Container) och
  [Voldsrud/ha-plejd-cloud](https://github.com/Voldsrud/ha-plejd-cloud)
  (styr via Plejds moln, bryter mot lokalprincipen).
- **Plats och meshtest:** homelabbet står på kontoret, som är en annan byggnad än
  huset. Kontorets utebelysning och husets belysning ligger i samma Plejd-system.
  Johan verifierade 2026-12-26 att en lampa i den avlägsna byggnaden går att
  styra över enbart Bluetooth från kontoret, så meshet når över avståndet.
  Därför räcker en Bluetooth-proxy eller laptopens egen adapter vid kontoret.
  Ingen Tailscale-nod behövs i huset för Plejd.
- **I drift sedan 2026-12-26:** `hass-plejd` version 0.21.3 ligger i
  `/opt/homeassistant/config/custom_components/plejd` på homelabbet. Home
  Assistant använder laptopens egen Bluetooth (`/run/dbus` är mountad i
  containern), så ingen Bluetooth-proxy behövs. Plejd upptäcktes automatiskt,
  Johan loggade in med sitt Plejd-konto, och lampor i kontoret och i den andra
  byggnaden styrs från Home Assistant. Enheter, namn och områden
  importerades från Plejd (bland annat Utomhus, Gästrummet (tidigare Sovrum Stuga), Kontor Stuga,
  Utbyggnad).
- **Versioner:** homelabbet kör Home Assistant 2026.12.2 (uppdaterat
  2026-12-26) och Plejd v0.21.3, som fungerade efter uppdateringen. Senare
  versioner (0.22.x) kan nu installeras, men det är inte gjort.
- **Att tänka på:** Plejd-appen och Home Assistant kan inte styra samma
  nätanslutna don samtidigt. Meshets pålitlighet över avståndet bör följas upp.
  Plejd-molnet måste vara uppe när Home Assistant startar om (nycklarna hämtas
  då). Ingen GWY-01 används.

## Referenser

- [Home Assistant ZHA](https://www.home-assistant.io/integrations/zha/)
- [Home Assistant Matter](https://www.home-assistant.io/integrations/matter/)
- [Home Assistant Connect ZBT-2](https://www.home-assistant.io/connect/zbt-2)
- [Home Assistant Thread](https://www.home-assistant.io/integrations/thread/)
- [Home Assistant Xiaomi BLE](https://www.home-assistant.io/integrations/xiaomi_ble)
- [Meec Tools fontänpump 015271 hos Jula](https://www.jula.se/catalog/bygg-och-farg/badrum-och-vvs/vattenpumpar/tradgardspumpar/fontanpump-015271/)
- [Waveshare ESP32-C3-Zero-M hos Electrokit](https://www.electrokit.com/esp32-c3-utvecklingskort-with-headers)

Konkreta produktval, priser och köpstatus hanteras löpande i Todoist
(projektet `home-automation`), inte i denna fil.
