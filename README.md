# Pool Controller

Lokale Steuerung für Poolpumpe, UV-Lampe und zukünftige Komponenten einer Poolanlage.

## Projektziel

Der Pool Controller übernimmt zunächst folgende Aufgaben:

- zeitabhängige Steuerung der UV-Lampe
- hardwareseitige Sperre der UV-Lampe während des Badebetriebs
- unabhängiger Betrieb der Poolpumpe
- Vorbereitung einer temperaturabhängigen Pumpenlaufzeit
- Nutzung von PV-Überschuss für den Pumpenbetrieb
- lokale Speicherung von Messwerten, Zuständen und Laufzeiten
- Weboberfläche für Status, Diagnose und Einstellungen
- vollständige technische Projektdokumentation

## Grundregeln

### UV-Lampe

Die UV-Lampe darf nur eingeschaltet werden, wenn:

- das UV-Zeitfenster aktiv ist
- die Poolpumpe läuft
- ausreichender Wasserdurchfluss vorhanden ist
- die Badebetriebssperre entriegelt ist
- keine Störung anliegt

Das erste vorgesehene Zeitfenster ist täglich von 06:00 bis 08:00 Uhr.

Die Badebetriebssperre betrifft ausschließlich die UV-Lampe. Die Poolpumpe darf während des Badebetriebs weiterhin laufen.

### Poolpumpe

Die Poolpumpe wird später anhand folgender Kriterien gesteuert:

- tägliche temperaturabhängige Mindestlaufzeit
- PV-Überschuss
- bereits erreichte Tageslaufzeit
- maximale Tageslaufzeit
- manuelle Freigabe oder Sperre
- Schutz- und Fehlerzustände

Bevor überschüssige PV-Energie ins Netz eingespeist wird, soll die Poolpumpe bevorzugt laufen, sofern keine Schutzbedingung dagegen spricht.

## Systemarchitektur

Das Projekt wird in klar getrennte Ebenen aufgeteilt:

1. Hardware und elektrische Verriegelungen
2. GPIO- und Sensorzugriffe
3. Steuerlogik
4. lokale MariaDB
5. Statusverwaltung
6. Weboberfläche
7. Schnittstelle zur PV-Steuerung

Das Dashboard zeigt Zustände an und ermöglicht Bedienhandlungen. Die eigentlichen Steuerentscheidungen werden ausschließlich in der Steuerlogik getroffen.

## Projektverzeichnis

```text
pool-controller/
├── backup/
├── design/
├── docs/
├── logs/
├── scripts/
├── services/
├── sql/
│   └── migrations/
├── static/
├── templates/
├── app.py
├── config.py
├── control.py
├── db.py
├── gpio.py
├── logger.py
├── scheduler.py
├── status.py
├── CHANGELOG.md
├── README.md
└── requirements.txt
