-- 09_queries.sql: Q1 to Q8, then 6 extra queries (run after schema and seed)

USE competition_db;

-- non-cancelled means status = 'registered' because the only other value is 'cancelled'

-- Q1. All events with organizer and venue names and their division, ordered by start time.
-- Result: 10 rows, E10 first, then E01 to E09
-- 2 JOINs bring in the organizer name & venue name
-- E10 is first because it starts on 2026-09-01, before all the others
SELECT e.event_id, e.title, e.start_time, e.division, o.name AS organizer_name, v.name AS venue_name
FROM event e
JOIN organizer o ON o.organizer_id = e.organizer_id
JOIN venue v ON v.venue_id = e.venue_id
ORDER BY e.start_time;

-- Q2. Each student with the number of non-cancelled registrations, including students with zero.
-- Result: 22 rows. S01 has 5. S07, S11, S20, S21 & S22 have 0
-- LEFT JOIN keeps students with no registrations -> they show 0
-- S07 & S11 only have cancelled rows -> also 0
SELECT s.student_id, s.name, COUNT(r.event_id) AS active_registrations
FROM student s
LEFT JOIN registration r ON r.student_id = s.student_id AND r.status = 'registered'
GROUP BY s.student_id, s.name
ORDER BY s.student_id;

-- Q3. Events with zero non-cancelled registrations.
-- Result: E05, E07, E10
-- NOT IN keeps events that have no 'registered' row
-- E07 is in here because it only has cancelled ones
SELECT e.event_id, e.title, e.division
FROM event e
WHERE e.event_id NOT IN (SELECT event_id FROM registration WHERE status = 'registered')
ORDER BY e.event_id;

-- Q4. Events with more than three non-cancelled registrations (use GROUP BY/HAVING).
-- Result: E01 (7), E02 (5), E03 (6), E04 (4), E08 (6), E09 (7)
-- WHERE drops cancelled rows first, then HAVING keeps counts over 3
-- E06 has exactly 3 -> not in the list
SELECT e.event_id, e.title, COUNT(r.status) AS active_registrations
FROM event e
JOIN registration r ON r.event_id = e.event_id
WHERE r.status = 'registered'
GROUP BY e.event_id, e.title
HAVING COUNT(r.status) > 3
ORDER BY e.event_id;

-- Q5. Students registered for at least one event organized by a specified organizer.
-- Result: 10 students: S01, S02, S03, S04, S05, S06, S08, S09, S10, S16
-- the specified organizer here is O01
-- S07 & S11 only have cancelled rows -> not in the list
SELECT DISTINCT s.student_id, s.name
FROM student s
JOIN registration r ON r.student_id = s.student_id
JOIN event e ON e.event_id = r.event_id
WHERE r.status = 'registered' AND e.organizer_id = 'O01'
ORDER BY s.student_id;

-- Q6. Students whose number of non-cancelled registrations exceeds the average count per student
-- (include zero-registration students in the average).
-- Result: 15 students. S01 has 5. S02, S03 & S05 have 3. the other 11 have 2
-- average = non-cancelled registrations / all students = 38 / 22 = 1.73
-- all 22 students, so the ones with zero count too
SELECT s.student_id, s.name, COUNT(r.event_id) AS active_registrations
FROM student s
LEFT JOIN registration r ON r.student_id = s.student_id AND r.status = 'registered'
GROUP BY s.student_id, s.name
HAVING COUNT(r.event_id) > (SELECT COUNT(*) FROM registration WHERE status = 'registered')
                         / (SELECT COUNT(*) FROM student)
ORDER BY active_registrations DESC, s.student_id;

-- Q7. For each division represented in the data, list the number of distinct students with at
-- least one non-cancelled entry in that division, including divisions with zero active entrants.
-- Result: advanced 0, novice 11, open 12
-- LEFT JOIN keeps divisions with nobody -> advanced shows 0
-- DISTINCT counts each student once per division
SELECT e.division, COUNT(DISTINCT r.student_id) AS active_students
FROM event e
LEFT JOIN registration r ON r.event_id = e.event_id AND r.status = 'registered'
GROUP BY e.division
ORDER BY e.division;

-- Q8. A transaction demonstrating a cancellation while retaining the registration record; show
-- the resulting state and roll back the demonstration or run it against a disposable copy.
-- Result: S02 in E06 is registered, then cancelled, then registered after the rollback
-- the SELECTs show the state before, after the UPDATE & after ROLLBACK
-- E06 has 4 rows every time -> nothing is deleted
START TRANSACTION;

SELECT student_id, event_id, status FROM registration WHERE event_id = 'E06' ORDER BY student_id;

UPDATE registration
SET status = 'cancelled'
WHERE student_id = 'S02' AND event_id = 'E06';

SELECT student_id, event_id, status FROM registration WHERE event_id = 'E06' ORDER BY student_id;

ROLLBACK;

SELECT student_id, event_id, status FROM registration WHERE event_id = 'E06' ORDER BY student_id;


-- Extra: the 3 lists asked for in requirement 6 of the assignment

-- X1. Events without any registration
-- Result: E05, E10
SELECT event_id, title
FROM event
WHERE event_id NOT IN (SELECT event_id FROM registration)
ORDER BY event_id;

-- X2. Students without any registration
-- Result: S20, S21, S22
SELECT student_id, name
FROM student
WHERE student_id NOT IN (SELECT student_id FROM registration)
ORDER BY student_id;

-- X3. Events with cancelled registrations
-- Result: E01, E02, E03, E04, E06, E07, E08
SELECT event_id, title
FROM event
WHERE event_id IN (SELECT event_id FROM registration WHERE status = 'cancelled')
ORDER BY event_id;


-- Extra: the 3 rules a CHECK can't enforce. Each query lists the rows that break the rule

-- C1. Events with more capacity than their venue has seats
-- Result: 0 rows
SELECT e.event_id, e.capacity, v.seat_capacity
FROM event e
JOIN venue v ON v.venue_id = e.venue_id
WHERE e.capacity > v.seat_capacity;

-- C2. Two events at the same venue that overlap in time
-- Result: 0 rows (E02 starts when E01 ends in the same room, which is allowed)
SELECT a.event_id AS event_a, b.event_id AS event_b, a.venue_id
FROM event a
JOIN event b ON a.venue_id = b.venue_id
WHERE a.event_id < b.event_id AND a.start_time < b.end_time AND b.start_time < a.end_time;

-- C3. Events with more non-cancelled registrations than their capacity
-- Result: 0 rows (E06 is full with 3 out of 3, which is allowed)
SELECT e.event_id, e.capacity, COUNT(r.status) AS active_registrations
FROM event e
JOIN registration r ON r.event_id = e.event_id
WHERE r.status = 'registered'
GROUP BY e.event_id, e.capacity
HAVING COUNT(r.status) > e.capacity;
