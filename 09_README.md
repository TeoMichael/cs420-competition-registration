# Team 09 – Interfaculty Competition Registration

CS420 Introduction to Database Systems – Database Design Challenge (Thursday class)

## Team members and responsibilities

| Member | Student ID | Responsibilities |
|---|---|---|
| Phạm Đức Trí | 1694589 | Organizer & Venue: Q1 (events with organizer, venue and division), Q5 (students registered for an event of a given organizer) |
| Trần Thành Đạt | 1695358 | Event: Q3 (events with no active registration), Q4 (events with more than three active registrations), Q7 (active students per division) |
| Trần Công Khanh | 1695318 | Registration & Student: Q2 (active registrations per student), Q6 (students above the average), Q8 (cancellation transaction with ROLLBACK) |

The ER diagram, relational schema, seed data and design report were designed and reviewed by the whole team.

## Files

| File | Content |
|---|---|
| `09_er_diagram.pdf` | ER diagram: entities, attributes, keys, cardinalities, participation |
| `09_design_report.pdf` | Design report: requirements → ER → schema, assumptions, FDs and normal form, integrity trade-offs |
| `09_schema.sql` | Creates the fresh database `competition_db` (5 tables) |
| `09_seed.sql` | Sample data |
| `09_queries.sql` | Required queries Q1–Q8 (with expected results) and two rule checks C1, C2 |
| `09_README.md` | This file |

## Environment

- MySQL Community Server **8.0** (tested on 8.0.46), InnoDB storage engine
- Any client works: MySQL Workbench or the `mysql` command line

## Running order

The scripts must be run in this order. `09_schema.sql` drops and recreates `competition_db`, so the whole sequence can be repeated at any time and always gives the same result.

```bash
mysql -u root -p < 09_schema.sql
mysql -u root -p < 09_seed.sql
mysql -u root -p < 09_queries.sql
```

In MySQL Workbench: open each file and run it with *Execute All* (lightning icon), in the same order.

Q8 runs inside a transaction and ends with `ROLLBACK`, so running `09_queries.sql` does not change the data.

## Database overview

| Table | Primary key | Foreign keys |
|---|---|---|
| `student` | `student_id` (email is UNIQUE) | – |
| `organizer` | `organizer_id` | – |
| `venue` | `venue_id` | – |
| `event` | `event_id` | `organizer_id` → organizer, `venue_id` → venue |
| `registration` | (`student_id`, `event_id`) | `student_id` → student, `event_id` → event |

Seed data: 22 students, 4 organizers, 4 venues, 10 events (all three divisions), 46 registrations (38 registered, 8 cancelled). It includes events with no active registration (E05, E07, E10), students with no registration (S20–S22), cancelled registrations, and one small event at full capacity (E06, 3/3).

## Design assumptions

1. Each contest offering is one `event`; a contest held twice is two events.
2. A student belongs to exactly one department, stored as `dept_name` (no separate department table, since the requirements give no department attributes).
3. `division` is one of `novice`, `open`, `advanced` (CHECK constraint).
4. Each event has an `end_time` (later than `start_time`), so that two events at the same venue can be checked for time overlap.
5. "Active" means `status = 'registered'`. A cancellation is an `UPDATE` of `status` to `'cancelled'`; the row is never deleted. Foreign keys use `ON DELETE RESTRICT` so registration history cannot be removed by deleting a student or an event.
6. A student who cancels and registers again reuses the same row (status back to `'registered'`), because the primary key allows one record per student per event.
7. Two rules cannot be enforced by a simple CHECK because they involve other rows or tables: event capacity ≤ venue seat capacity, and no time overlap at the same venue. The same holds for "active registrations ≤ event capacity". These are explained in the design report and verified on the seed data by checks C1 and C2 in `09_queries.sql`.

## AI assistance

**Tool:** Claude (Anthropic), used through claude.ai.

**What the AI helped with**
- **Seed data (main use):** generating the sample data in `09_seed.sql` so that it covers every case the assignment asks for (events with no registrations, unregistered students, cancelled registrations, an event at full capacity).
- **The `end_time` idea:** suggesting an `end_time` attribute for `event` so that a time conflict between two events at the same venue can be defined (`a.start_time < b.end_time AND b.start_time < a.end_time`).
- **Drafts:** first drafts of the schema script, the required queries Q1–Q8, the ER and schema diagrams, this README and the design report. The team reviewed and edited these drafts.

**What the team did**
- Chose the final design: kept the simplest schema of five relations and removed extra ideas suggested during discussion (a department table, a contest type, a cancellation timestamp).
- Reviewed the query drafts, each member taking the queries listed in the responsibilities above, and rewrote Q3, Q4, Q7 and the rule checks C1, C2.
- Ran every script on MySQL 8.0 in the order above, checked the results of Q1–Q8 by hand against the seed data, and tested the constraints with invalid inserts (duplicate email, capacity 0, end before start, wrong division or status, unknown organizer, duplicate registration, deleting a student who has registrations). All were rejected as expected.
- The team is responsible for all submitted work and can explain how each part works.

**Key prompts (paraphrased from Vietnamese)**
1. "Based on the assignment requirements, propose an ER diagram and a relational schema for the competition registration system, keeping the design as simple as possible."
2. "Explain how to detect a time conflict between two events at the same venue, with and without an `end_time` attribute."
3. "Write the MySQL 8.0 schema script with primary keys, named foreign keys, UNIQUE, NOT NULL and CHECK constraints."
4. "Generate reproducible seed data that meets the minimum counts and includes events with no registrations, unregistered students, cancelled registrations and an event at full capacity."
5. "Draft the required queries Q1–Q8 with their expected results on the seed data."
6. "Explain how cancelled registrations are excluded when counting registrations against event capacity."
7. "Draft the README and the design report from the final schema, seed data and queries."
