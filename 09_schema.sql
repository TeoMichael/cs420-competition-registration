-- 09_schema.sql: create database competition_db (MySQL 8.0+, InnoDB)

DROP DATABASE IF EXISTS competition_db;
CREATE DATABASE competition_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;
USE competition_db;

-- student: student info, unique email
CREATE TABLE student (
    student_id  VARCHAR(10)   NOT NULL,
    name        VARCHAR(60)   NOT NULL,
    email       VARCHAR(100)  NOT NULL,
    dept_name   VARCHAR(40)   NOT NULL,
    CONSTRAINT pk_student        PRIMARY KEY (student_id),
    CONSTRAINT uq_student_email  UNIQUE (email),
    CONSTRAINT chk_student_email CHECK (email LIKE '%_@_%._%')
) ENGINE = InnoDB;

-- organizer: contest organizer and contact phone
CREATE TABLE organizer (
    organizer_id  VARCHAR(10)  NOT NULL,
    name          VARCHAR(60)  NOT NULL,
    phone         VARCHAR(15)  NOT NULL,
    CONSTRAINT pk_organizer PRIMARY KEY (organizer_id)
) ENGINE = InnoDB;

-- venue: room and seating capacity
CREATE TABLE venue (
    venue_id       VARCHAR(10)  NOT NULL,
    name           VARCHAR(60)  NOT NULL,
    seat_capacity  INT          NOT NULL,
    CONSTRAINT pk_venue           PRIMARY KEY (venue_id),
    CONSTRAINT chk_venue_capacity CHECK (seat_capacity > 0)
) ENGINE = InnoDB;

-- event table
CREATE TABLE event (
    event_id      VARCHAR(10)  NOT NULL,
    title         VARCHAR(100) NOT NULL,
    start_time    DATETIME     NOT NULL,
    end_time      DATETIME     NOT NULL,
    capacity      INT          NOT NULL,
    division      VARCHAR(10)  NOT NULL,
    organizer_id  VARCHAR(10)  NOT NULL,
    venue_id      VARCHAR(10)  NOT NULL,
    CONSTRAINT pk_event            PRIMARY KEY (event_id),
    CONSTRAINT chk_event_capacity  CHECK (capacity > 0),
    CONSTRAINT chk_event_time      CHECK (end_time > start_time),
    CONSTRAINT chk_event_division  CHECK (division IN ('novice', 'open', 'advanced')),
    CONSTRAINT fk_event_organizer  FOREIGN KEY (organizer_id)
        REFERENCES organizer (organizer_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_event_venue      FOREIGN KEY (venue_id)
        REFERENCES venue (venue_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

-- not done by a CHECK (a CHECK can only see its own row):
-- 1. capacity <= venue.seat_capacity (needs the venue table)
-- 2. two events at the same venue can't overlap in time (needs other event rows)

-- registration: student <-> event, cancel = UPDATE status (record kept)
CREATE TABLE registration (
    student_id  VARCHAR(10)  NOT NULL,
    event_id    VARCHAR(10)  NOT NULL,
    reg_time    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      VARCHAR(10)  NOT NULL DEFAULT 'registered',
    CONSTRAINT pk_registration        PRIMARY KEY (student_id, event_id),
    CONSTRAINT chk_registration_status CHECK (status IN ('registered', 'cancelled')),
    CONSTRAINT fk_registration_student FOREIGN KEY (student_id)
        REFERENCES student (student_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_registration_event   FOREIGN KEY (event_id)
        REFERENCES event (event_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;
