---
title: "firstOf()"
order: 113
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.578e5d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# firstOf()

- defined in: `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 22 · unrecovered: 0
- arguments: `IN TIMESTAMP WITH TIME ZONE, -- $1 date<br>IN VARCHAR -- $2 part of date`
- returns: `DATE`
- also defined in `db/postgresql/functions/firstOf.sql` (plpgsql)
- also defined in `db/oracle/functions/firstOf.sql` (plsql)
- also defined in `migration-historic/354a-360lts/postgresql/683_BF2079794.sql` (plpgsql)
- also defined in `migration-historic/360lts-i1.0a/postgresql/794_791_BF3214377_FixFirstOf.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 1733 | `assign` |  |  |  |
| 1734 | `assign` |  |  |  |
| 1735 | `if` | `$2 IN ('') / $2 IN ('') / $2 IN ('') / $2 IN ('IYYY','IY','I') / $2 IN ('SYYYY','YYYY','YEAR','SYEAR','YYY','YY','Y') / $2 IN ('Q') / $2 IN ('MONTH','MON','MM','RM') / $2 IN ('IW') / $2 IN ('W') / $2 IN ('DDD','DD','J') / $2 IN ('DAY','DY','D') / $2 IN ('HH','HH12','HH24') / $2 IN ('MI') / $2 IN ('') / $2 IN ('') / $2 IN ('')` |  |  |
| 1736 | · `assign` |  |  |  |
| 1738 | · `assign` |  |  |  |
| 1740 | · `assign` |  |  |  |
| 1742 | · `assign` |  |  |  |
| 1744 | · `assign` |  |  |  |
| 1746 | · `assign` |  |  |  |
| 1748 | · `assign` |  |  |  |
| 1750 | · `assign` |  |  |  |
| 1752 | · `assign` |  |  |  |
| 1754 | · `assign` |  |  |  |
| 1756 | · `assign` |  |  |  |
| 1758 | · `assign` |  |  |  |
| 1760 | · `assign` |  |  |  |
| 1762 | · `assign` |  |  |  |
| 1764 | · `assign` |  |  |  |
| 1766 | · `assign` |  |  |  |
| 1768 | · `assign` |  |  |  |
| 1770 | `assign` |  |  |  |
| 1771 | `return` |  |  |  |

