-- 09_queries.sql: Q1-Q8 (run after 09_schema.sql and 09_seed.sql)

USE competition_db;

-- Q1. Events with organizer, venue and division, ordered by start time
-- Result: 10 rows, E01 -> E10
SELECT e.event_id,
       e.title,
       e.start_time,
       e.division,
       o.name AS organizer_name,
       v.name AS venue_name
FROM event AS e
JOIN organizer AS o ON o.organizer_id = e.organizer_id
JOIN venue     AS v ON v.venue_id     = e.venue_id
ORDER BY e.start_time, e.event_id;

-- Q2. Non-cancelled registrations per student, including zero
-- Result: 22 rows; S07, S11, S20, S21, S22 = 0; S01 = 5
SELECT s.student_id,
       s.name,
       COUNT(r.event_id) AS active_registrations
FROM student AS s
LEFT JOIN registration AS r
       ON r.student_id = s.student_id
      AND r.status = 'registered'
GROUP BY s.student_id, s.name
ORDER BY s.student_id;

-- Q3. Events with zero non-cancelled registrations
-- Result: E05, E07, E10
SELECT e.event_id,
       e.title,
       e.division
FROM event AS e
WHERE NOT EXISTS (
        SELECT 1
        FROM registration AS r
        WHERE r.event_id = e.event_id
          AND r.status = 'registered'
      )
ORDER BY e.event_id;

-- Q4. Events with more than three non-cancelled registrations
-- Result: E01 (7), E02 (5), E03 (6), E04 (4), E08 (6), E09 (7)
SELECT e.event_id,
       e.title,
       COUNT(*) AS active_registrations
FROM event AS e
JOIN registration AS r ON r.event_id = e.event_id
WHERE r.status = 'registered'
GROUP BY e.event_id, e.title
HAVING COUNT(*) > 3
ORDER BY e.event_id;

-- Q5. Students registered for at least one event of a given organizer (@organizer_id)
-- Result (O01): S01, S02, S03, S04, S05, S06, S08, S09, S10, S16
SET @organizer_id = 'O01';

SELECT s.student_id,
       s.name,
       s.dept_name
FROM student AS s
WHERE EXISTS (
        SELECT 1
        FROM registration AS r
        JOIN event AS e ON e.event_id = r.event_id
        WHERE r.student_id   = s.student_id
          AND r.status       = 'registered'
          AND e.organizer_id = @organizer_id
      )
ORDER BY s.student_id;

-- Q6. Students above the average non-cancelled count per student (zeros included)
-- Result: average = 38/22 = 1.7273; 15 students with >= 2 registrations
WITH student_count AS (
    SELECT s.student_id,
           s.name,
           COUNT(r.event_id) AS active_registrations
    FROM student AS s
    LEFT JOIN registration AS r
           ON r.student_id = s.student_id
          AND r.status = 'registered'
    GROUP BY s.student_id, s.name
)
SELECT student_id,
       name,
       active_registrations,
       (SELECT ROUND(AVG(active_registrations), 4) FROM student_count) AS avg_per_student
FROM student_count
WHERE active_registrations > (SELECT AVG(active_registrations) FROM student_count)
ORDER BY active_registrations DESC, student_id;

-- Q7. Distinct active students per division, including divisions with zero
-- Result: novice 11, open 12, advanced 0
SELECT e.division,
       COUNT(DISTINCT r.student_id) AS active_students
FROM event AS e
LEFT JOIN registration AS r
       ON r.event_id = e.event_id
      AND r.status = 'registered'
GROUP BY e.division
ORDER BY FIELD(e.division, 'novice', 'open', 'advanced');

-- Q8. Transaction: cancel a registration, keep the record, then roll back
-- Result: S02/E06 becomes 'cancelled' inside the transaction (E06: 2/3 active),
--         back to 'registered' after ROLLBACK

-- Q8.1 State before
SELECT 'before' AS phase, r.student_id, r.event_id, r.reg_time, r.status
FROM registration AS r
WHERE r.event_id = 'E06'
ORDER BY r.student_id;

START TRANSACTION;

-- Q8.2 Cancel = UPDATE status (no DELETE)
UPDATE registration
SET status = 'cancelled'
WHERE student_id = 'S02'
  AND event_id   = 'E06'
  AND status     = 'registered';

-- Q8.3 State inside the transaction
SELECT 'inside transaction' AS phase, r.student_id, r.event_id, r.reg_time, r.status
FROM registration AS r
WHERE r.event_id = 'E06'
ORDER BY r.student_id;

SELECT e.event_id,
       e.capacity,
       SUM(r.status = 'registered') AS active_registrations,
       SUM(r.status = 'cancelled')  AS cancelled_records,
       COUNT(*)                     AS total_records
FROM event AS e
JOIN registration AS r ON r.event_id = e.event_id
WHERE e.event_id = 'E06'
GROUP BY e.event_id, e.capacity;

-- Q8.4 Undo the demonstration
ROLLBACK;

-- Q8.5 State after rollback
SELECT 'after rollback' AS phase, r.student_id, r.event_id, r.reg_time, r.status
FROM registration AS r
WHERE r.event_id = 'E06'
ORDER BY r.student_id;

-- Checks for the 2 event rules a CHECK can't do

-- C1. Events with a bigger capacity than their venue's seat_capacity
-- Result: 0 rows
SELECT e.event_id,
       e.capacity,
       v.venue_id,
       v.seat_capacity
FROM event AS e
JOIN venue AS v ON v.venue_id = e.venue_id
WHERE e.capacity > v.seat_capacity;

-- C2. Two events at the same venue whose times overlap
-- Result: 0 rows
SELECT a.event_id AS event_a,
       b.event_id AS event_b,
       a.venue_id
FROM event AS a
JOIN event AS b ON b.venue_id = a.venue_id
               AND a.event_id < b.event_id
WHERE a.start_time < b.end_time
  AND b.start_time < a.end_time;
