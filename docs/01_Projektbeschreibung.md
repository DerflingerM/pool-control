# Pool Controller – Projektbeschreibung

**Version:** 0.1.0  
**Projektbeginn:** 13. Juli 2026  
**Autor:** Manfred Derflinger  
**Status:** Entwicklung  

## 1. Ausgangssituation

Für die Poolanlage soll eine eigenständige lokale Steuerung aufgebaut werden. Die erste Ausbaustufe steuert eine Poolpumpe und eine UV-Lampe.

Die Steuerung soll später mit der bestehenden PV-Steuerung zusammenarbeiten. Bei verfügbarem PV-Überschuss soll die Poolpumpe bevorzugt betrieben werden, bevor elektrische Energie ins Netz eingespeist wird.

Alle Betriebsdaten, Laufzeiten, Messwerte und Ereignisse sollen lokal gespeichert werden.

## 2. Projektziel

Ziel ist eine langfristig erweiterbare Poolsteuerung mit folgenden Eigenschaften:

- lokaler und unabhängiger Betrieb
- klare Trennung von Hardware, Steuerlogik, Datenbank und Dashboard
- sichere Verriegelung der UV-Lampe
- temperaturabhängige Pumpenlaufzeit
- Nutzung von PV-Überschuss
- lokale MariaDB
- nachvollziehbare Zustände und Entscheidungsgründe
- vollständige Projektdokumentation
- Versionsverwaltung über GitHub

## 3. Erste Ausbaustufe

Die erste Ausbaustufe umfasst:

- zeitgesteuerte UV-Lampe
- UV-Betriebsfenster täglich von 06:00 bis 08:00 Uhr
- Poolpumpe als Voraussetzung für den UV-Betrieb
- Durchflussfreigabe als Voraussetzung für den UV-Betrieb
- Badebetriebssperre
- manuelle Betriebsarten
- lokale Status- und Ereignisspeicherung

## 4. Badebetriebssperre

Die Badebetriebssperre betrifft ausschließlich die UV-Lampe.

### Taster gedrückt

- Badebetrieb aktiv
- UV-Lampe hardwareseitig gesperrt
- UV-Lampe softwareseitig als gesperrt angezeigt
- Poolpumpe darf weiterlaufen

### Taster entriegelt

- UV-Lampe grundsätzlich freigegeben
- Einschaltung nur bei erfüllten Zeit- und Sicherheitsbedingungen
- Poolpumpe bleibt unabhängig steuerbar

Der Taster soll nach dem Prinzip eines verriegelnden Sicherheitsschalters arbeiten. Ein Öffnerkontakt unterbricht direkt den Steuerstromkreis des UV-Schützes.

Ein zweiter Kontakt soll den Zustand an den Raspberry Pi melden.

## 5. UV-Steuerung

Die UV-Lampe darf nur aktiv sein, wenn alle folgenden Bedingungen erfüllt sind:

1. UV-Funktion ist aktiviert
2. aktuelle Uhrzeit liegt zwischen 06:00 und 08:00 Uhr
3. Poolpumpe läuft
4. Wasserdurchfluss ist bestätigt
5. Badebetriebssperre ist entriegelt
6. keine UV-Störung liegt vor
7. keine manuelle Sperre ist aktiv

Die PV-Steuerung darf die Badebetriebssperre und andere Sicherheitsbedingungen niemals übergehen.

## 6. Pumpensteuerung

Die Poolpumpe wird unabhängig von der Badebetriebssperre gesteuert.

Spätere Entscheidungsparameter:

- Poolwassertemperatur
- notwendige tägliche Mindestlaufzeit
- bisherige Tageslaufzeit
- maximale Tageslaufzeit
- PV-Überschuss
- Netzbezug
- manuelle Freigabe oder Sperre
- Schutz- und Fehlerzustände

## 7. Temperaturabhängige Laufzeit

Die erforderliche tägliche Pumpenlaufzeit wird später anhand der Poolwassertemperatur berechnet.

Mit steigender Wassertemperatur steigt die notwendige Umwälz- und Filterzeit. Die konkreten Werte werden nach Messungen und Betriebserfahrung optimiert.

## 8. PV-Integration

Bei verfügbarem PV-Überschuss soll die Poolpumpe bevorzugt eingeschaltet werden.

Dabei gelten folgende Grundregeln:

- Pflichtlaufzeit hat Vorrang
- PV-Betrieb darf die Laufzeit zeitlich vorziehen
- PV-Betrieb darf die Laufzeit innerhalb definierter Grenzen verlängern
- kurze Wolkenphasen dürfen nicht zu häufigem Schalten führen
- bei veralteten oder fehlenden PV-Daten arbeitet die Poolsteuerung selbstständig weiter

## 9. Datenbank

Es wird eine lokale MariaDB verwendet.

Vorgesehene Inhalte:

- Geräte
- Einstellungen
- aktueller Status
- Messwerte
- Laufzeiten
- Ereignisse
- Fehler
- Steuerentscheidungen

## 10. Erweiterungsmöglichkeiten

Spätere Erweiterungen können umfassen:

- pH-Messung und Dosierung
- Redoxmessung
- Chlorregelung
- Wasserstand
- Filterdruck
- automatische Rückspülung
- Poolheizung
- Wärmepumpe
- Solarabsorber
- Frostschutz
- Abdeckungsstatus
- Wetterprognose
- Benachrichtigungen
