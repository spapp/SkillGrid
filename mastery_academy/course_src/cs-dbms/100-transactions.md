---
id: db-transactions
title: Transactions and ACID
level: 3
minutes: 12
module: Part 4: Design and integrity
---
A **transaction** groups steps into one unit: either **all succeed** or **none** stick. Campus fee transfer from wallet to college account must not leave money in limbo. "Explain ACID with an example" is one of the most repeated viva and interview questions in DBMS.

## ACID (viva table)

| Letter | Meaning | Exam one-liner |
|---|---|---|
| A | Atomicity | All or nothing |
| C | Consistency | Rules (constraints) stay true |
| I | Isolation | Concurrent txs do not break each other |
| D | Durability | Committed data survives crash |

```sql
CREATE TABLE wallet (
  roll INTEGER PRIMARY KEY,
  balance REAL NOT NULL CHECK (balance >= 0)
);
INSERT INTO wallet VALUES (101, 500.0), (102, 200.0);
BEGIN TRANSACTION;
UPDATE wallet SET balance = balance - 150 WHERE roll = 101;
UPDATE wallet SET balance = balance + 150 WHERE roll = 102;
COMMIT;
SELECT balance FROM wallet WHERE roll = 101;
```

```output
350.0
```

Consistency check: before, 500 + 200 = 700; after, 350 + 350 = 700. Money moved, total unchanged.

**ROLLBACK** undoes work since `BEGIN` when something fails.

```sql
CREATE TABLE wallet (
  roll INTEGER PRIMARY KEY,
  balance REAL NOT NULL CHECK (balance >= 0)
);
INSERT INTO wallet VALUES (201, 50.0);
BEGIN TRANSACTION;
UPDATE wallet SET balance = balance - 10 WHERE roll = 201;
ROLLBACK;
SELECT balance FROM wallet WHERE roll = 201;
```

```output
50.0
```

## Lost update — a worked schedule

Hostel mess has 10 dinner coupons left. Two clerks sell one coupon each at the same time, with no isolation:

| Time | Clerk T1 | Clerk T2 | coupons in DB |
|---|---|---|---|
| t1 | read coupons = 10 | | 10 |
| t2 | | read coupons = 10 | 10 |
| t3 | write 10 − 1 = 9 | | 9 |
| t4 | | write 10 − 1 = 9 | 9 |

Two coupons were sold but the count fell by only 1 — T2 overwrote T1's update. A serial order (T1 fully, then T2) gives 8, the correct answer.

## Isolation levels and the problems they stop

| Level | Dirty read | Non-repeatable read | Phantom read |
|---|---|---|---|
| Read uncommitted | possible | possible | possible |
| Read committed | prevented | possible | possible |
| Repeatable read | prevented | prevented | possible |
| Serializable | prevented | prevented | prevented |

This is the SQL standard table; individual DBMS products often prevent more than the minimum.

> warn: Forgetting `COMMIT` is a classic lab mistake. In many clients the changes stay invisible to other users and are rolled back when you close the session.

> note: Real DBMS expose isolation levels (READ COMMITTED, SERIALIZABLE). Interview tip: **lost update** and **dirty read** are fixed by choosing a stricter level, with a small speed cost.

?? COMMIT means? | Undo everything | Save all changes in transaction* | Lock table forever | It makes the updates permanent.
?? Atomicity is? | All steps complete or none* | Always parallel | No indexes | A failure rolls everything back.
?? In the coupon schedule, what should the final count be if both sales are kept? | 9 | 8* | 10 | Two coupons sold from 10 leaves 8; 9 is the lost-update result.

Q: Give an example where isolation matters.
A: Two clerks updating the same seat map for a train booking — without isolation both might sell the same berth.
T: Transactions
