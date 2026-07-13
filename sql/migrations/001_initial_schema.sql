-- Pool Controller
-- Migration 001
-- Initiales Datenbankschema

CREATE TABLE IF NOT EXISTS schema_migrations (
    version VARCHAR(20) PRIMARY KEY,
    description VARCHAR(255) NOT NULL,
    applied_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE IF NOT EXISTS pool_devices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    device_key VARCHAR(50) NOT NULL,
    device_name VARCHAR(100) NOT NULL,
    device_type VARCHAR(50) NOT NULL,
    enabled TINYINT(1) NOT NULL DEFAULT 1,
    description VARCHAR(255),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    UNIQUE KEY uq_pool_devices_device_key (device_key),
    KEY idx_pool_devices_device_type (device_type),
    KEY idx_pool_devices_enabled (enabled)
);


CREATE TABLE IF NOT EXISTS pool_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    value_text VARCHAR(255),
    value_num DECIMAL(14,3),
    value_bool TINYINT(1),
    unit VARCHAR(30),
    category VARCHAR(50) NOT NULL DEFAULT 'general',
    description VARCHAR(255),
    editable TINYINT(1) NOT NULL DEFAULT 1,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    KEY idx_pool_settings_category (category)
);


CREATE TABLE IF NOT EXISTS pool_live_status (
    device_key VARCHAR(50) PRIMARY KEY,
    requested_state TINYINT(1) NOT NULL DEFAULT 0,
    actual_state TINYINT(1) NOT NULL DEFAULT 0,
    available TINYINT(1) NOT NULL DEFAULT 1,
    reason VARCHAR(100),
    fault_code VARCHAR(100),
    fault_text VARCHAR(255),
    last_changed_at DATETIME,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_pool_live_status_device
        FOREIGN KEY (device_key)
        REFERENCES pool_devices(device_key)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


CREATE TABLE IF NOT EXISTS pool_measurements (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    measured_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    pool_temperature DECIMAL(5,2),
    air_temperature DECIMAL(5,2),

    pv_surplus_w INT,
    grid_power_w INT,
    battery_soc DECIMAL(5,2),

    pump_running TINYINT(1),
    uv_running TINYINT(1),
    bathing_lock_active TINYINT(1),
    flow_ok TINYINT(1),

    source VARCHAR(50),
    quality VARCHAR(30) NOT NULL DEFAULT 'OK',

    KEY idx_pool_measurements_measured_at (measured_at),
    KEY idx_pool_measurements_quality (quality)
);


CREATE TABLE IF NOT EXISTS pool_runtime_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    device_key VARCHAR(50) NOT NULL,

    started_at DATETIME NOT NULL,
    stopped_at DATETIME,
    runtime_seconds INT,

    start_reason VARCHAR(100),
    stop_reason VARCHAR(100),

    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_pool_runtime_log_device
        FOREIGN KEY (device_key)
        REFERENCES pool_devices(device_key)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    KEY idx_pool_runtime_log_device_started (
        device_key,
        started_at
    ),

    KEY idx_pool_runtime_log_open (
        device_key,
        stopped_at
    )
);


CREATE TABLE IF NOT EXISTS pool_events (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    event_type VARCHAR(50) NOT NULL,
    severity VARCHAR(20) NOT NULL DEFAULT 'INFO',
    device_key VARCHAR(50),

    message VARCHAR(255) NOT NULL,
    details TEXT,

    KEY idx_pool_events_created_at (created_at),
    KEY idx_pool_events_severity (severity),
    KEY idx_pool_events_device_key (device_key),

    CONSTRAINT fk_pool_events_device
        FOREIGN KEY (device_key)
        REFERENCES pool_devices(device_key)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);


CREATE TABLE IF NOT EXISTS pool_state_history (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    device_key VARCHAR(50) NOT NULL,
    old_state TINYINT(1),
    new_state TINYINT(1) NOT NULL,

    reason VARCHAR(100),
    source VARCHAR(50) NOT NULL DEFAULT 'controller',

    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_pool_state_history_device
        FOREIGN KEY (device_key)
        REFERENCES pool_devices(device_key)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    KEY idx_pool_state_history_device_changed (
        device_key,
        changed_at
    )
);


INSERT INTO pool_devices
(
    device_key,
    device_name,
    device_type,
    enabled,
    description
)
VALUES
(
    'pump',
    'Poolpumpe',
    'pump',
    1,
    'Umwälz- und Filterpumpe'
),
(
    'uv',
    'UV-Lampe',
    'uv',
    1,
    'UV-Wasserbehandlung'
)
ON DUPLICATE KEY UPDATE
    device_name = VALUES(device_name),
    device_type = VALUES(device_type),
    description = VALUES(description);


INSERT INTO pool_live_status
(
    device_key,
    requested_state,
    actual_state,
    available,
    reason
)
VALUES
(
    'pump',
    0,
    0,
    1,
    'INITIALIZED'
),
(
    'uv',
    0,
    0,
    1,
    'INITIALIZED'
)
ON DUPLICATE KEY UPDATE
    device_key = VALUES(device_key);


INSERT INTO pool_settings
(
    setting_key,
    value_text,
    value_num,
    value_bool,
    unit,
    category,
    description,
    editable
)
VALUES
(
    'uv_start',
    '06:00',
    NULL,
    NULL,
    NULL,
    'uv',
    'Beginn des täglichen UV-Zeitfensters',
    1
),
(
    'uv_end',
    '08:00',
    NULL,
    NULL,
    NULL,
    'uv',
    'Ende des täglichen UV-Zeitfensters',
    1
),
(
    'uv_enabled',
    NULL,
    NULL,
    1,
    NULL,
    'uv',
    'UV-Steuerung aktiviert',
    1
),
(
    'pump_min_runtime_minutes',
    NULL,
    120,
    NULL,
    'min',
    'pump',
    'Minimale tägliche Pumpenlaufzeit',
    1
),
(
    'pump_max_runtime_minutes',
    NULL,
    720,
    NULL,
    'min',
    'pump',
    'Maximale tägliche Pumpenlaufzeit',
    1
),
(
    'pv_control_enabled',
    NULL,
    NULL,
    0,
    NULL,
    'pv',
    'PV-Überschusssteuerung aktiviert',
    1
),
(
    'pv_start_surplus_w',
    NULL,
    800,
    NULL,
    'W',
    'pv',
    'PV-Überschuss zum Einschalten der Pumpe',
    1
),
(
    'pv_stop_grid_import_w',
    NULL,
    300,
    NULL,
    'W',
    'pv',
    'Netzbezug zum Ausschalten der Pumpe',
    1
)
ON DUPLICATE KEY UPDATE
    description = VALUES(description),
    unit = VALUES(unit),
    category = VALUES(category);


INSERT INTO schema_migrations
(
    version,
    description
)
VALUES
(
    '001',
    'Initiales Datenbankschema'
)
ON DUPLICATE KEY UPDATE
    description = VALUES(description);
