# DIY dropbevattning och öppet smart hem

Detta projekt bygger ett billigt, pumpdrivet dropbevattningssystem för en
enskild odlingskruka och lägger grunden för ett lokalt, öppet smart hem.

## Dokumentation

- [Arkitektur och utbyggnadsplan](docs/architecture.md)
- [Inköpslista och produktbeslut](docs/shopping-list.md)
- [Home Assistant-automationer](docs/home-assistant-automation.yaml)

## Status

Projektet är i planerings- och inköpsfas. Home Assistant Container kör nu på
homelabbet; onboarding, backup och hårdvaruanslutningar återstår. Befintlig
Plejd-belysning fortsätter att användas separat.

## Protokollbeslut

Zigbee är ett pragmatiskt förstahandsalternativ för batterisensorer i den första
bevattningsversionen, främst eftersom det finns mogna, lokalt användbara
produkter för jordfukt och temperatur. Det är inte ett krav för den övergripande
arkitekturen och ska inte låsa framtida inköp.

Matter/Thread är ett aktivt framtidsspår. Radio väljs efter den konkreta
produkten och dess lokala Home Assistant-stöd. Ingen koordinator köps innan
Home Assistant Container, backup och nätverk är verifierade.
