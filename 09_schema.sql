-- 09_schema.sql: creates competition_db and its 5 tables (MySQL 8.0.16 or newer)

DROP DATABASE IF EXISTS competition_db;
CREATE DATABASE competition_db;
USE competition_db;

CREATE TABLE student (
    student_id  VARCHAR(10)   NOT NULL,
    name        VARCHAR(60)   NOT NULL,
    email       VARCHAR(100)  NOT NULL,
    dept_name   VARCHAR(40)   NOT NULL,
    PRIMARY KEY (student_id),
    CONSTRAINT uq_student_email UNIQUE (email)
) ENGINE = InnoDB;

CREATE TABLE organizer (
    organizer_id  VARCHAR(10)  NOT NULL,
    name          VARCHAR(60)  NOT NULL,
    phone         VARCHAR(15)  NOT NULL,
    PRIMARY KEY (organizer_id)
) ENGINE = InnoDB;

CREATE TABLE venue (
    venue_id       VARCHAR(10)  NOT NULL,
    name           VARCHAR(60)  NOT NULL,
    seat_capacity  INT          NOT NULL,
    PRIMARY KEY (venue_id),
    CONSTRAINT chk_venue_capacity CHECK (seat_capacity > 0)
) ENGINE = InnoDB;

CREATE TABLE event (
    event_id      VARCHAR(10)   NOT NULL,
    title         VARCHAR(100)  NOT NULL,
    start_time    DATETIME      NOT NULL,
    end_time      DATETIME      NOT NULL,
    capacity      INT           NOT NULL,
    division      VARCHAR(20)   NOT NULL,
    organizer_id  VARCHAR(10)   NOT NULL,
    venue_id      VARCHAR(10)   NOT NULL,
    PRIMARY KEY (event_id),
    CONSTRAINT chk_event_time CHECK (end_time > start_time),
    CONSTRAINT chk_event_capacity CHECK (capacity > 0),
    CONSTRAINT chk_event_division CHECK (division IN ('novice', 'open', 'advanced')),
    CONSTRAINT fk_event_organizer FOREIGN KEY (organizer_id)
        REFERENCES organizer (organizer_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_event_venue FOREIGN KEY (venue_id)
        REFERENCES venue (venue_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

-- to cancel, UPDATE status to 'cancelled' and keep the row
CREATE TABLE registration (
    student_id  VARCHAR(10)  NOT NULL,
    event_id    VARCHAR(10)  NOT NULL,
    reg_time    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      VARCHAR(20)  NOT NULL DEFAULT 'registered',
    PRIMARY KEY (student_id, event_id),
    CONSTRAINT chk_registration_status CHECK (status IN ('registered', 'cancelled')),
    CONSTRAINT fk_registration_student FOREIGN KEY (student_id)
        REFERENCES student (student_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_registration_event FOREIGN KEY (event_id)
        REFERENCES event (event_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

-- a CHECK only sees its own row, so it can't enforce these 3 rules
-- (09_queries.sql checks them with C1, C2 and C3):
-- 1. an event's capacity can't be more than its venue's seat_capacity
-- 2. two events at the same venue can't overlap in time
-- 3. an event's active registrations can't be more than its capacity
