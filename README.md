# DIY dropbevattning och öppet smart hem

Detta projekt dokumenterar ett lokalt, öppet smart hem. Första praktiska
systemet är ett billigt, pumpdrivet dropbevattningssystem för upp till fyra
plantor i ett odlingstält i källaren.

## Dokumentation

- [Arkitektur och utbyggnadsplan](docs/architecture.md)
- [Home Assistant-automationer](docs/home-assistant-automation.yaml)
- [Luftvärmepump och varmvattenberedare i Nösund](docs/luftvarmepump-nosund.md)

Inköpslista och köpstatus hanteras i Todoist (projektet `home-automation`),
inte som en fil i detta repo.

## Status

Home Assistant Container kör på homelabbet. Onboarding, första backupen,
åtkomstkontroll och hårdvaruanslutningar återstår.

Kapillärbevattningen är klar som testlösning. Nästa bevattningsversion är en
12 V DIY-lösning med StyraHem GR030-pump, GR005-mikrobevattning, 1,7 bars
tryckregulator och fyra droppunkter. Pumpen ska styras lokalt med ESPHome och
MOSFET/DC-relä. Flottörbrytare, läckageskydd, hård tidsgräns och kalibrering av
faktisk vattenmängd krävs innan schemaautomation aktiveras. Den gamla
Meec/Biltema-kombinationen och Shelly Outdoor Plug är inte längre huvudspår.

Projektorn är en Andersson PDX-L3000, Smart Wi-Fi Full HD, 120 W, med inbyggda
appar men utan fungerande Chromecast. En Google TV Streamer föreslås som
mediaspelare men köps inte innan den har provats, se `docs/architecture.md`. En celexon Economy manuell projektorduk, 90 tum,
16:9, artikel 1090253, är beställd. Den har 200 × 113 cm bildyta, svart
ljusblockerande baksida och ska monteras framför ett fönster. Stabil vågrät
infästning på cirka 225–230 cm krävs; sidoljus kan behöva mörkläggningsgardin.

Befintlig Plejd-belysning fortsätter att användas separat och byggs inte ut.

## Aktuella grundbeslut

- Home Assistant Container är lokalt nav på homelabbets Docker-miljö.
- Zigbee/ZHA är förstahandsval för batterisensorer; koordinator köps efter
  verifierad Home Assistant-installation och faktisk sensorinventering.
- ESPHome används för egen lokal pumpstyrning och annan egen elektronik.
- 230 V och vatten hålls fysiskt separerade.
- Alla pumpar ska ha pausvillkor, maximal körtid och skydd mot tom tank och
  vattenläckage.

## Protokollbeslut

Zigbee är ett pragmatiskt förstahandsalternativ för batterisensorer i den första
bevattningsversionen, främst eftersom det finns mogna, lokalt användbara
produkter för jordfukt och temperatur. Det är inte ett krav för den övergripande
arkitekturen och ska inte låsa framtida inköp.

Matter/Thread är ett aktivt framtidsspår. Radio väljs efter den konkreta
produkten och dess lokala Home Assistant-stöd. Ingen koordinator köps innan
Home Assistant Container, backup och nätverk är verifierade.
