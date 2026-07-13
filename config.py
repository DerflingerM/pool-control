"""
Zentrale Basiskonfiguration des Pool Controllers.

Technische Grundparameter und sichere Standardwerte werden hier hinterlegt.
Zugangsdaten und systemspezifische Geheimnisse kommen später aus einer
lokalen .env-Datei und werden nicht im Git-Repository gespeichert.
"""

from datetime import time
import os


# --------------------------------------------------
# Projekt
# --------------------------------------------------

PROJECT_NAME = "Pool Controller"
PROJECT_VERSION = "0.1.0"

TIMEZONE = "Europe/Vienna"


# --------------------------------------------------
# Steuerzyklus
# --------------------------------------------------

CONTROL_INTERVAL_SECONDS = 5


# --------------------------------------------------
# UV-Lampe
# --------------------------------------------------

UV_ENABLED = True

UV_START = time(6, 0)
UV_END = time(8, 0)

# Sicherheitsbedingungen
UV_REQUIRE_PUMP = True
UV_REQUIRE_FLOW = True
UV_REQUIRE_BATH_LOCK_RELEASE = True

# Verzögerungen gegen kurze Signalwechsel
UV_START_DELAY_SECONDS = 10
UV_STOP_DELAY_SECONDS = 2


# --------------------------------------------------
# Poolpumpe
# --------------------------------------------------

PUMP_ENABLED = True

# Erste sichere Standardwerte.
# Die endgültigen Werte werden nach Ermittlung von Poolgröße,
# Pumpenleistung und tatsächlicher Wasserqualität festgelegt.
PUMP_MIN_RUNTIME_MINUTES = 120
PUMP_MAX_RUNTIME_MINUTES = 720

PUMP_MIN_ON_SECONDS = 300
PUMP_MIN_OFF_SECONDS = 180


# --------------------------------------------------
# PV-Überschuss
# --------------------------------------------------

PV_CONTROL_ENABLED = False

PV_START_SURPLUS_W = 800
PV_STOP_GRID_IMPORT_W = 300

PV_START_DELAY_SECONDS = 180
PV_STOP_DELAY_SECONDS = 300

PV_DATA_MAX_AGE_SECONDS = 60


# --------------------------------------------------
# Temperatur
# --------------------------------------------------

POOL_TEMPERATURE_CONTROL_ENABLED = False

# Vorläufige temperaturabhängige Mindestlaufzeiten.
# Schlüssel: Pooltemperatur in Grad Celsius
# Wert: tägliche Mindestlaufzeit in Minuten
POOL_TEMP_RUNTIME_MINUTES = {
    18: 120,
    20: 180,
    22: 240,
    24: 300,
    26: 360,
    28: 480,
    30: 600,
}


# --------------------------------------------------
# GPIO
# --------------------------------------------------

# Die Pinbelegung wird festgelegt, sobald Relais,
# Schütze, Taster und Sensoren ausgewählt sind.

GPIO_PUMP_RELAY = None
GPIO_UV_RELAY = None

GPIO_BATH_LOCK = None
GPIO_FLOW_SENSOR = None
GPIO_UV_FAULT = None


# --------------------------------------------------
# Datenbank
# --------------------------------------------------

DB_HOST = os.getenv("POOL_DB_HOST", "localhost")
DB_PORT = int(os.getenv("POOL_DB_PORT", "3306"))
DB_NAME = os.getenv("POOL_DB_NAME", "pooldb")
DB_USER = os.getenv("POOL_DB_USER", "pooluser")
DB_PASSWORD = os.getenv("POOL_DB_PASSWORD", "")

DB_CONNECT_TIMEOUT_SECONDS = 5


# --------------------------------------------------
# Status und Logging
# --------------------------------------------------

STATUS_FILE = "/opt/pool-controller/status.json"
LOG_DIRECTORY = "/opt/pool-controller/logs"
LOG_LEVEL = os.getenv("POOL_LOG_LEVEL", "INFO")


# --------------------------------------------------
# Dashboard
# --------------------------------------------------

DASHBOARD_HOST = "0.0.0.0"
DASHBOARD_PORT = 5000
DASHBOARD_DEBUG = False
