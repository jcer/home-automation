# Nätverk och utbyggnad (Nösund)

Status 2026-12-27. Inget är inköpt. Husets repeater är flyttad, men resultatet
är inte mätt.

## Beslut och inriktning

- Nästa steg: mät med repeatern på den nya platsen (se Mätplan). Köp inget innan
  dess.
- Förslag om mätningen inte räcker: två noder TP-Link Omada EAP650-Desktop. En
  tredje i uterummet bara om mätning visar behov. Ej beslutat.
- Kabel mellan eller genom byggnader är uteslutet. Fiber är sista utvägen.
- 5G-mobilroutern behålls som WAN så länge det går.

## Nuläge

- 5G-routern står i kontoret på en hylla, cirka 70 cm upp, mot en vägg utan
  hinder. Enligt Johan pekar den rakt mot matplatsens södra del. Även en
  repeater finns i kontoret.
- Husets repeater satt i ett uttag bredvid kylen. Den flyttades 2026-12-27,
  enligt planen till matplatsens sydöstra hörn. Exakt plats och höjd är inte
  bekräftade.
- Tidigare prövat: uttaget vid väggen mot sovrummet, norr om murstocken. Gav
  dålig koppling till huvudnoden.
- Uterummet saknar bra täckning. Där finns en projektor.

## Underlag från ritningarna

Ritningarna från 2024 ligger i repot `livet`, `nosund/uterummet/` och
`nosund/friggan/`. Det byggda kan avvika. Avstånden är avlästa ur ritning.

- Huset är cirka 14 × 10 m. Uterummet ligger i nordvästra hörnet, intill
  sovrummet och allrummet. Matplatsen är utbyggnaden mot söder.
- Murstocken står mellan allrum och kök, kylen i kökets nordöstra hörn.
- Friggeboden (5,9 × 2,6 m) ligger öster om huset, ungefär där den tidigare
  mindre boden stod (Johan). Kontoret ligger i dess sydöstra ände.
- Kontoret till matplatsen: cirka 12 m. Matplatsens sydöstra hörn till
  uterummet: cirka 10 m, genom öppningen mot allrummet och utan murstocken i
  vägen.
- Friggeboden och tillbyggnadens nya ytterväggar är ritade som regelvägg med
  gips och mineralull, inte timmer. Friggeboden har plåttak.
- Huvudhusets äldre väggar har ingen materialangivelse. Tidigare uppgift är
  timmer, ej bekräftat.

## Mätplan

Kör 2–3 hastighetstest per plats, med mobildata avstängt och mobilen ansluten
till husets repeater. Mät även bredvid routern som referens.

| Plats | Långsamt här betyder |
| :--- | :--- |
| Bredvid repeatern | Länken från kontoret är för svag |
| Sovrummet | Räckvidden i huset brister, om det är snabbt vid repeatern |
| Uterummet | Samma, extra nod i uterummet kan vara motiverad |

Åtgärder att pröva, i ordning:

1. Svag länk: stäng av kontorets repeater och anslut husets direkt till routern,
   så att det bara blir ett trådlöst hopp. Prova även routern på 170 cm höjd,
   minst 30 cm från taket, och kontrollera att 5G-mottagningen inte försämras.
2. Dålig räckvidd: flytta repeatern stegvis norrut längs matplatsens östra vägg.
3. Fortsatt svag länk: utred en utomhusnod på friggeboden före köp av
   inomhusnoder.

## Köpförslag

TP-Link Omada EAP650-Desktop, två stycken. Skäl: bordsmodell med strömadapter,
stöd för Omada Mesh, fyra nätverksportar och styrning från en egen
Omada-controller i Docker på homelabbet i stället för leverantörsmoln.

- Pris: cirka 3 000 kr för två, cirka 1 500 kr för en tredje. Uppskattat från
  ett brittiskt pris (cirka 121 GBP styck, kontrollerat 2026-12-27). Inget
  svenskt pris hittat.
- Mesh kräver controller. Att den kan köras helt utan molnkonto är inte provat.
- Modellen har inget eget band för länken mellan noderna. Ett hopp kan ungefär
  halvera hastigheten.
- Kontrollera att strömadapter ingår i EU-versionen.
- Bortvalt: Deco XE75. Den använder 6 GHz för länken mellan noderna, vilket är
  olämpligt genom väggarna, och kräver troligen TP-Link-konto (ej verifierat).
- Reserv: powerline inom samma elgrupp.

Projektinköp spåras i Todoist.

## Öppna frågor

- 5G-routerns modell: ledig LAN-port och bridge-läge (dubbel NAT mot Home
  Assistant och Tailscale).
- Huvudhusets väggmaterial: timmer eller regelvägg med gips och isolering.
- Projektorns mediaspelare, se `architecture.md`. Projektorn (Andersson
  PDX-L3000) saknar enligt återförsäljarna nätverksport och går på Wi-Fi.

## Utbyggnad av systemet (idé)

- Sensorer först: läckage, temperatur, dörr/fönster, rörelse (Zigbee via ZBT-2
  och ZHA, efter protokollbeslutet). Nätanslutna Zigbee-pluggar som routrar i
  andra byggnaden.
- Kameror sist: RTSP/ONVIF utan moln, Frigate på homelabbet, nås via
  Tailscale. Integritet och nätbelastning avgör.
- I Nösund väger frånvarolarm och frostskydd tyngre än kameror.

## Plejd-schemaläggning

- Plejd-scheman körs i Plejd-nätverket och läses inte in i Home Assistant.
- Alternativ om de flyttas: Schedule-hjälpare + automation, Local Calendar eller
  Scheduler-komponenten (HACS, overifierad mot 2026.12).
- Todoist-uppgift finns i projektet `home-automation ⚙️`.

## Gästrummet

Sovrum Stuga heter Gästrummet i dashboarden. Entity-ID:n
(`light.sovrum_stuga_*`) är oförändrade. Områdesnamnet i Home Assistant är inte
ändrat ännu.
