CREATE SCHEMA IF NOT EXISTS raw;

DROP TABLE IF EXISTS raw.daily_activity;
CREATE TABLE raw.daily_activity (
    id                         BIGINT,
    activity_date              TEXT,
    total_steps                INTEGER,
    total_distance             NUMERIC(10, 4),
    tracker_distance           NUMERIC(10, 4),
    logged_activities_distance NUMERIC(10, 4),
    very_active_distance       NUMERIC(10, 4),
    moderately_active_distance  NUMERIC(10, 4),
    light_active_distance      NUMERIC(10, 4),
    sedentary_active_distance  NUMERIC(10, 4),
    very_active_minutes        INTEGER,
    fairly_active_minutes      INTEGER,
    lightly_active_minutes     INTEGER,
    sedentary_minutes          INTEGER,
    calories                   INTEGER
);

DROP TABLE IF EXISTS raw.hourly_calories;
CREATE TABLE raw.hourly_calories (
    id            BIGINT,
    activity_hour TEXT,
    calories      INTEGER
);

DROP TABLE IF EXISTS raw.hourly_intensities;
CREATE TABLE raw.hourly_intensities (
    id                BIGINT,
    activity_hour     TEXT,
    total_intensity   INTEGER,
    average_intensity NUMERIC(10, 6)
);

DROP TABLE IF EXISTS raw.hourly_steps;
CREATE TABLE raw.hourly_steps (
    id            BIGINT,
    activity_hour TEXT,
    step_total    INTEGER
);

DROP TABLE IF EXISTS raw.minute_sleep;
CREATE TABLE raw.minute_sleep (
    id     BIGINT,
    date   TEXT,
    value  INTEGER,
    log_id BIGINT
);