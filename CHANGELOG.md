# Changelog

Alle wesentlichen Änderungen am Pool Controller werden in dieser Datei dokumentiert.

Das Projekt verwendet eine an Semantic Versioning angelehnte Versionierung:

- `0.x.x` – Entwicklung
- `1.x.x` – stabile Versionen
- Hauptversionswechsel – grundlegende Architekturänderungen

## [0.1.0] - 2026-07-13

### Hinzugefügt

- GitHub-Repository eingerichtet
- Projektverzeichnis unter `/opt/pool-controller` angelegt
- grundlegende Verzeichnisstruktur erstellt
- Dokumentationsstruktur vorbereitet
- Python-Grundmodule angelegt
- lokale MariaDB als Datenbankplattform festgelegt
- UV-Zeitfenster von 06:00 bis 08:00 Uhr definiert
- Badebetriebssperre für die UV-Lampe festgelegt
- unabhängiger Betrieb der Poolpumpe festgelegt
- spätere temperaturabhängige Pumpenlaufzeit vorgesehen
- spätere PV-Überschusssteuerung der Poolpumpe vorgesehen
- `.gitignore` erstellt
- Projektbeschreibung erstellt

### Architekturentscheidungen

- UV-Lampe und Poolpumpe werden getrennt gesteuert
- die Badebetriebssperre betrifft ausschließlich die UV-Lampe
- die UV-Lampe benötigt eine hardwareseitige Verriegelung
- die Pumpe darf während des Badebetriebs weiterlaufen
- Steuerlogik und Dashboard bleiben getrennt
- technische Basisparameter werden in `config.py` hinterlegt
- veränderbare Betriebsparameter können später in der lokalen Datenbank gespeichert werden
