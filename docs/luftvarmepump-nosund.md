# Luftvärmepump och varmvattenberedare i Nösund

Underlag och beslutsunderlag, 2026-12-26. Inget är köpt, installerat eller
ändrat. Inköp kräver Johans ja.

## Slutsats

- **Beslut 2026-12-26 (Johan):** Panasonic Comfort Cloud får användas för
  pumpen i Nösund som ett avgränsat undantag från principen om lokal kontroll.
  Skäl: ingen maskinvara och inget ingrepp i innedelen (garantifrågan faller),
  fungerar med pumpens inbyggda Wi-Fi, kostar 0 kr, och pumpen värmer vidare på
  egen termostat om molnet ligger nere.
- Undantaget gäller bara bekvämlighet: frånvaroläge och förvärmning. Frostlarm
  och "huset svarar inte" ska bygga på en separat givare som inte går via
  Panasonic. Ingen säkerhetsfunktion får bero på Comfort Cloud.
- Utväg om molnintegrationen slutar fungera, eller om Novitech godkänner
  ingreppet: ESPHome på servicekontakten CN-CNT i innedelen (lokalt).
- Risker med molnvägen: integrationen `panasonic_cc` är inofficiell och hade fel
  i juni 2026, Panasonic kan spärra kontot efter upprepade inloggningsförsök,
  Panasonic ser när huset används, och det finns ingen lokal reservväg.
- Modellstödet för ESPHome är inte verifierat: en användare har rapporterat
  CS-NZ25YKE-1 fungerande på CN-CNT. Det är en enda community-rapport, och
  det är oklart om den installerade enheten (faktura: "NZ25YKE") är samma
  hårdvarurevision.
- Garantipåverkan av ESPHome-vägen går inte att fastställa utifrån underlaget.
  Garantifrågan till Novitech hanteras av Johan i ett annat projekt och ingår inte
  här. ESPHome-vägen ska inte påbörjas före skriftligt besked.
- Med molnvägen behövs ingen Tailscale-nod i huset: Home Assistant når
  Panasonic över internet. Nätverket i huset behöver bara fungera. ESPHome-vägen
  kräver en subnet router i huset.
- Börja med larm och frånvaroläge. Styrning mot spotpris och effekttaxa är inte
  värt arbetet ännu.

Rekommenderad väg: `panasonic_cc` för frånvaro och förvärmning, med separat
larmgivare för frost och strömavbrott. Använd ett separat Panasonic-konto för
Home Assistant och undvik upprepade inloggningsförsök. Inget är beslutat om
ESPHome.

## Utrustning

Installerad 2026-12-21 av Novitech AB.

| | |
|---|---|
| Luftvärmepump | Panasonic NZ25 (CS-NZ25YKE + CU-NZ25YKE), en innedel. Ersätter Mitsubishi MSZ-FD25VA från 2012 |
| Varmvattenberedare | Nibe Eminent-R 55 L, bytt samtidigt. Ersatte en NIBE EVH 16-55-R (1/3 kW) |
| Uppvärmd yta | Pumpen är huvudvärme för cirka 50 m² |
| Ej nådd av pumpen | Ett tillbyggt rum med elelement och kamin. Toalett och hall har golvvärme |
| El | Pumpen har en egen elgrupp. Husets huvudsäkring är 16 A. Elnätsavtalet har effekttaxa |
| Garanti | 5 år från Novitech, till 2031-12-21. Servicekrav är inte angivet. Panasonics egna villkor har inte hittats |
| Betalt | 31 590 kr efter ROT (pump 14 390, beredare 8 800, arbete 12 000, ROT −3 600) |

Från databladet (retailer-hostat, se källor): 2,5 kW kyla, 3,4 kW värme nominellt
(0,85–6,5 kW), SCOP 5,0, högsta eleffekt värme 1,78 kW, drift ner till −25 °C
med 2,25 kW värmeeffekt, inbyggt Wi-Fi.

Att göra: fotografera typskyltarna (innedel, utedel, beredare) och notera
serienummer och exakt modellbeteckning. Fakturan saknar serienummer och intyg.

## 1. Sätt att läsa och styra pumpen

| Väg | Lokalt? | Status för NZ25YKE |
|---|---|---|
| ESPHome på CN-CNT (`panasonic_ac`-komponenten, `type: cnt`) | Ja, helt | CS-NZ25YKE-1 listad som fungerande, inklusive 8/15 °C-frostskydd. En rapport, ingen officiell support |
| Comfort Cloud via HACS-integrationen `panasonic_cc` | Nej, moln och Panasonic-konto | Fungerar enligt användare, men kräver inloggning, har haft återkommande fel (juni 2026) och risk för kontospärr |
| Google Assistant / Alexa | Nej, moln | Stöds enligt databladet. Ingen nytta för Home Assistant |
| IR-sändare (ESPHome) | Ja | Inte undersökt för den här modellen. Ger ingen status tillbaka |

**ESPHome på CN-CNT (rekommenderad).**

- Komponenten är en ersättare för Panasonics tillbehör CZ-TACG1 och fungerar mot
  CN-CNT och CN-WLAN. På enheter med båda portar kan de användas oberoende av
  varandra, men det är inte verifierat för just den här modellen med inbyggt Wi-Fi.
- Maskinvara: ESP32 (testad med ESP32-C3), nivåomvandlare 5 V till 3,3 V med minst
  två kanaler, fyra kablar till CN-CNT. ESP matas med 5 V från pumpens kontakt.
- Kräver ESPHome och Home Assistant 2026.4.0 eller nyare enligt README.
- Uppdateras var 5:e sekund. Exponerar klimatenhet (läge, 16–30 °C i 0,5-steg,
  fläkt, svängning, förinställningar), utomhustemperatur, innetemperatur
  (pumpens egen givare), avfrostning, estimerad effekt i watt (uppskattat av
  pumpen, inte mätt), kompressorstatus och 8/15 °C-frostskydd.
- Inte stöd för nanoe-G.
- Rapporterat problem: en ESP32-C3 SuperMini matad från CN-CNT fick inte Wi-Fi med
  standardeffekt. `output_power: 8.5dB` löste det.
- Under 16 °C börvärde går pumpen bara via 8/15-läget (värme, fläkt 5, 8–15 °C).

**Verifiering som saknas:**

- Fabrikat och revision för den installerade innedelen ("-1"-suffix?).
- Att CN-CNT-kontakten finns och sitter åtkomligt på den enhet som levererades.
- Om inbyggd Wi-Fi påverkas när en ESP kopplas på CN-CNT.

Det går inte att veta utan att titta i innedelen.

## 2. Garanti

Går inte att fastställa.

- Novitechs 5 år är dokumenterad i offert och orderbekräftelse utan villkor,
  och jag har inte hittat några skriftliga garantivillkor från Novitech.
- Panasonics egna garantivillkor för Sverige har inte hittats. Återförsäljare
  anger 3 år materialgaranti från tillverkaren, 5 år när installation ingår,
  och att service kan krävas (Svenska Villavärme: efter 3 år).
- Inkopplingen innebär att innedelen öppnas och en extern enhet kopplas till en
  intern kontakt. En garantigivare kan hänvisa till ingreppet vid ett fel som
  kan kopplas till elektroniken. Konsumentköplagens reklamationsrätt påverkas
  inte av garantivillkor, men det är inte juridisk rådgivning.

Fråga Novitech skriftligt (förslag): "Påverkas er 5-årsgaranti och Panasonics
garanti om en ESP32-adapter kopplas på CN-CNT i innedelen NZ25YKE för lokal
styrning? Får ni göra installationen, eller godkänner ni att jag gör den? Kan
den i så fall tas bort utan spår?" Ett skriftligt ja eller nej avgör.

Ingreppet går att reversera: kontakten sitter på ett kontaktdon och kan dras ur.
Det tar inte bort att innedelen har öppnats.

## 3. Nätverk i Nösund

Svar från Johan 2026-12-26: huset har bredband och Wi-Fi, och Home Assistant
står på annan plats och nås via Tailscale.

- ESPHome-noden ansluter till Wi-Fi i huset, 2,4 GHz. Home Assistant på
  homelabbet ansluter mot noden på ESPHomes API (TCP 6053). Det kräver att
  homelabbet når husets nät, normalt via en Tailscale subnet router i huset.
  Noden själv har ingen Tailscale-klient såvitt jag vet (ej verifierat).
- Alternativ: en andra Home Assistant eller en MQTT-bro i huset. Mer drift för
  liten nytta.
- Zigbee-koordinatorn (ZBT-2) står vid homelabbet och når inte huset. Sensorer i
  Nösund måste vara Wi-Fi/ESPHome eller kräva en egen koordinator där.
- Om bredbandet eller Tailscale faller fortsätter pumpen med senast skickade
  inställning och sin egen termostat. Ingen säkerhetsfunktion får bero på att
  Home Assistant når huset.
- Husets router, brandvägg och eventuell CGNAT är inte kontrollerade.

## 4. Automationer

Rangordnat efter nytta i förhållande till arbete.

1. **Larm vid låg innetemperatur och när huset slutar svara.** Mest värde, ingen
   styrning av pumpen. En fristående temperaturgivare krävs: pumpens egen
   innegivare sitter i returluften, och noden som sitter på pumpen försvinner
   vid strömavbrott. Utan en andra oberoende enhet (egen ESP/Shelly på egen
   adapter) går det inte att skilja strömavbrott från att internet föll.
   Larm: "noden offline", "innetemp under X °C", "pumpen i avfrostning mycket
   länge".
2. **Frånvaroläge och förvärmning.** Aktivera 8/15 °C-läget när ingen är där
   och höj börvärdet innan ankomst. Enkelt när styrningen finns. Nyttan går
   inte att beräkna nu. Förbrukningsuppföljningen 2027-01-12 (se
   `livet/nosund/elavtal.md`) ger underlag.
3. **Spotpris och effekttaxa: vänta.** Pumpens högsta eleffekt är 1,78 kW, och
   husets högsta timeffekt var 5,7 kW (okt 2026), där beredare och andra laster
   väger tyngre. Det är oklart om effekten påverkar priset: avtalssidan har
   energiavgifter för låglast och höglast men ingen synlig effektavgift, och
   tiderna står inte på något papper. Fråga nätbolaget först. Elhandel är
   rörligt spotpris, så spotprisstyrning går att göra, men husets lilla värmebehov
   och trögheten i en bostad ger troligen små besparingar. Bygg inte detta tidigt.

Säkerhetsregel: ingen automation får stänga av pumpen eller sänka börvärdet så
att huset riskerar frost. Frostlarm och 8/15-läge ska finnas innan frånvaroläge
aktiveras.

## Kostnad (uppskattning, priser ej verifierade)

| Del | Uppskattning |
|---|---|
| ESP32-C3, nivåomvandlare, kontaktdon och kablar | 200–400 kr |
| Egen fristående temperatur-/larmgivare i huset | 100–300 kr |
| Tailscale subnet router i huset | 0 kr om befintlig utrustning kan användas, annars cirka 500–1 000 kr |
| Arbete | 0 kr om du gör det själv, annars installatörens timpris |
| Comfort Cloud | 0 kr, men moln |

Billigaste vägen är att göra själv med befintlig utrustning. Fråga innan något
köps.

## Öppna frågor

1. Novitechs skriftliga besked om garantin (se avsnitt 2).
2. Typskyltar: exakt modell, revision och serienummer.
3. Kommer ESP att få plats och åtkomst till CN-CNT i innedelen?
4. Finns en enhet i huset som kan vara Tailscale subnet router?
5. Fråga nätbolaget om effekttaxan: finns en effektavgift, och vilka tider är
   höglast?

## Källor (kontrollerade 2026-12-26)

- [duczz/ha-esphome-panasonic-ac](https://github.com/duczz/ha-esphome-panasonic-ac)
  (README, maskinvaruguide för CZ-TACG1/CN-CNT, tabell över rapporterat fungerande modeller)
- [PR #7: 8/15 °C-frostskydd, verifierat på CS-NZ25YKE-1](https://github.com/duczz/ha-esphome-panasonic-ac/pull/7)
- [DomiStyle/esphome-panasonic-ac](https://github.com/DomiStyle/esphome-panasonic-ac) (originalprojektet)
- [sockless-coding/panasonic_cc](https://github.com/sockless-coding/panasonic_cc)
  (Comfort Cloud-integration, kräver Panasonic-ID)
- [Datablad Panasonic NZ25YKE, återförsäljarens kopia](https://res.cloudinary.com/evoleska/image/upload/v1664952655/butysngfd3uzqa31arhy.pdf)
  (Panasonics egen produktsida gick inte att läsa automatiskt)
- Privat underlag i `livet/nosund/` (offert, orderbekräftelse, elavtal). Faktura och
  orderbekräftelse innehåller personnummer och har inte kopierats hit.
