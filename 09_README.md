# Team 09: Interfaculty Competition Registration

CS420 Introduction to Database Systems, Thursday class

## Team members and responsibilities

| Member | Student ID | Tables | Queries |
|---|---|---|---|
| Phạm Đức Trí | 1694589 | organizer, venue | Q1, Q5 |
| Trần Thành Đạt | 1695358 | event | Q3, Q4, Q7 |
| Trần Công Khanh (leader) | 1695318 | registration, student | Q2, Q6, Q8 |

We worked on the ER diagram, the sample data and the report together.

## MySQL version

MySQL 8.0.16 or newer, with InnoDB (older versions ignore CHECK). Tested on MySQL 8.4.13.

## Running order

```bash
mysql -u root -p < 09_schema.sql
mysql -u root -p < 09_seed.sql
mysql -u root -p < 09_queries.sql
```

In MySQL Workbench, open each file in the same order and run all of it.

`09_schema.sql` rebuilds the database `competition_db`, so you can repeat the three steps at any time. Q8 ends with `ROLLBACK`, so `09_queries.sql` does not change the data.

## Design assumptions

1. Each contest is one event, so `division` is a column in `event`.
2. A department is only a name in the assignment, so it is a column in `student` and not a table.
3. We added `end_time` to `event`. Without it we can't tell if two events at the same venue overlap.
4. A registration is active when its `status` is `registered`. Only active registrations count towards an event's capacity, and Q5 only lists active ones.
5. A student who cancels can't register for the same event again. There is only one record for each student and event, so registering again would overwrite the cancelled one.

## AI assistance

We used Claude (Anthropic): claude.ai (Trí) and Claude Code (Đạt).

What we used it for:

- the sample data (the main use), the idea of `end_time`, and the first draft of the other files
- rewriting Q3, Q4, Q7 and the checks C1 and C2
- reviewing the whole project against the assignment, then simplifying the SQL, redrawing the diagrams and rewriting the report and this README

We chose the final design. We removed extra parts that Claude suggested: a department table, a contest type and a cancellation time.

Main prompts in claude.ai (translated from Vietnamese, some paraphrased):

- "Draw a diagram of the whole project so I can see the idea and overall structure, correct and complete for the assignment requirements."
- "Remove the unnecessary parts; if you add anything, give me a short explanation."
- "How do we compare whether two events overlap, with and without end_time?"
- "Generate seed data that meets the assignment's requirements."
- "Continue with schema.sql."
- "How do we exclude cancelled registrations when counting against capacity?"
- "Check what we need to submit, what is missing and how to submit."

Main prompts in Claude Code (shortened):

- "Fully review the whole project. Compare it with the requirement sheet and find anything missing or too complicated."
- "Fix anything that needs fixing. Keep only what's needed and make it as simple as you can, so we understand it when we study for the final."
- "Format the report simply and use simpler words."

We ran the three scripts from the start and compared each result with the comment above its query. We also tried wrong inserts, such as a repeated email, capacity 0, an unknown organizer and a second registration for the same event. MySQL rejected all of them.
