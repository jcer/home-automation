# DIY dropbevattning och öppet smart hem

Detta projekt bygger ett billigt, pumpdrivet dropbevattningssystem för en
enskild odlingskruka och lägger grunden för ett lokalt, öppet smart hem.

## Dokumentation

- [Arkitektur och utbyggnadsplan](docs/architecture.md)
- [Inköpslista och produktbeslut](docs/shopping-list.md)
- [Home Assistant-automationer](docs/home-assistant-automation.yaml)

## Status

Projektet är i planerings- och inköpsfas. Home Assistant är inte installerat
ännu. Befintlig Plejd-belysning fortsätter att användas separat.

## Viktigaste beslutet

Zigbee blir primärt protokoll för nya sensorer och smarta uttag. Home Assistant
Connect ZBT-2 används först som Zigbee-koordinator. Matter/Thread sparas som
framtida komplement med separat radio om det behövs.

