# Team 09: Interfaculty Competition Registration

CS420 Introduction to Database Systems, Thursday class

## Team members and responsibilities

| Member | Student ID | Tables | Queries |
|---|---|---|---|
| Phạm Đức Trí | 1694589 | organizer, venue | Q1, Q5 |
| Trần Thành Đạt | 1695358 | event | Q3, Q4, Q7 |
| Trần Công Khanh (leader) | 1695318 | registration, student | Q2, Q6, Q8 |

We worked on the ER diagram design, schema diagram implementation, the sample data, queries and the report together.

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

1. Each contest is one event so `division` is a column in `event`.
2. A department is only a name in the assignment so it is a column in `student` and not a table.
3. We added `end_time` to `event`. Without it we can't tell if two events at the same venue overlap.
4. A registration is active when its `status` is `registered`. Only active registrations count towards an event's capacity, and Q5 only lists active ones.
5. A student who cancels can't register for the same event again. There is only one record for each student and event so registering again would overwrite the cancelled one.

## AI assistance

What we used it for:

- first draft of the schema diagram and ER diagram (brainstorm phase)
- `end_time` idea recommendation 
- the sample data (the main use)
- the checks C1 and C2
- the final formatting of our report (formatting of the report's structure and our wording)
- reviewing the whole project against the assignment to make sure we meet all requirements
- this README

Main prompts:

- "Read the full context of the group project, based on what we discussed please draw us your recommended draft of the ER diagram and schema diagram."
- "How do we compare whether two events overlap with and without end_time?"
- "Generate seed data that meets the assignment's requirements and all of our special cases."
- "Please write me your recc C1 and C2 so it's clearer."
- "How do we exclude cancelled registrations when counting against capacity?"
- "Check what we need to submit, what is missing and how to submit."
- "Fully review the whole project. Compare it with the requirement sheet and find anything missing or too complicated."
- "Review the report so far, please restructure our report and make our wordings simpler/easy to understand."
- "Push everything up as a PR, write me the README as well thanks."

We ran the three scripts from the start and compared each result with the comment above its query. We also tried wrong inserts, such as a repeated email, capacity 0, an unknown organizer and a second registration for the same event. MySQL rejected all of them.
