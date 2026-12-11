---
title: "adempiere.altercolumn()"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.de91a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.altercolumn()

- defined in: `postgres://idempiere-db/adempiere/function/altercolumn(tablename name, columnname name, datatype name, nullclause character varying, defaultclause character varying)`
- language: plpgsql · fidelity: statements · statements recovered: 59 · unrecovered: 0
- arguments: `tablename name, columnname name, datatype name, nullclause character varying, defaultclause character varying`
- returns: `void`
- also defined in `migration/i8.1z/postgresql/201807250000_IDEMPIERE-4579.sql` (plpgsql)
- also defined in `migration/i5.1/postgresql/201807111333_Ticket_AP2-357.sql` (plpgsql)

**Reads:** `INFORMATION_SCHEMA.ROLE_TABLE_GRANTS`, `PG_ATTRIBUTE`, `PG_CLASS`, `PG_DEPEND`, `PG_NAMESPACE`, `PG_REWRITE`, `PG_TYPE`

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 20 | `assign` |  |  |  |
| 21 | `if` | `datatype is not null` |  |  |
| 22 | · `sql` |  | pg_attribute, pg_class, pg_namespace, pg_type |  |
| 32 | · `assign` |  |  |  |
| 33 | · `if` | `typename = 'numeric' / strpos(sqltype,'character varying') = 1 / sqltype = 'timestamp without time zone'` |  |  |
| 34 | · · `assign` |  |  |  |
| 36 | · · `assign` |  |  |  |
| 38 | · · `assign` |  |  |  |
| 40 | · `if` | `lower(datatype) <> sqltype and lower(datatype) <> sqltype_short` |  |  |
| 41 | · · `assign` |  |  |  |
| 42 | · · `loop` |  | pg_attribute, pg_class, pg_depend, pg_namespace, pg_rewrite |  |
| 69 | · · · `raise` |  |  |  |
| 70 | · · · `assign` |  |  |  |
| 71 | · · · `assign` |  |  |  |
| 72 | · · · `assign` |  |  |  |
| 74 | · · `if` | `i > 0` |  |  |
| 75 | · · · `block` |  |  |  |
| 76 | · · · · `loop` |  |  |  |
| 77 | · · · · · `sql` |  | information_schema.role_table_grants |  |
| 81 | · · · · · `assign` |  |  |  |
| 82 | · · · · · `assign` |  |  |  |
| 83 | · · · · · `raise` |  |  |  |
| 84 | · · · · · `dynamic_execute` |  |  |  |
| 85 | · · · · · `assign` |  |  |  |
| 89 | · · · · `assign` |  |  |  |
| 90 | · · · · `if` | `i > 0` |  |  |
| 91 | · · · · · `loop` |  |  |  |
| 92 | · · · · · · `assign` |  |  |  |
| 93 | · · · · · · `raise` |  |  |  |
| 94 | · · · · · · `dynamic_execute` |  |  |  |
| 97 | · · · · `raise` |  |  |  |
| 100 | · · `assign` |  |  |  |
| 101 | · · `raise` |  |  |  |
| 102 | · · `dynamic_execute` |  |  |  |
| 103 | · · `assign` |  |  |  |
| 104 | · · `if` | `i > 0` |  |  |
| 105 | · · · `loop` |  |  |  |
| 106 | · · · · `assign` |  |  |  |
| 107 | · · · · `raise` |  |  |  |
| 108 | · · · · `dynamic_execute` |  |  |  |
| 109 | · · · · `assign` |  |  |  |
| 110 | · · · · `raise` |  |  |  |
| 111 | · · · · `dynamic_execute` |  |  |  |
| 117 | `if` | `defaultclause is not null` |  |  |
| 118 | · `if` | `lower(defaultclause) = 'null'` |  |  |
| 119 | · · `assign` |  |  |  |
| 121 | · · `if` | `defaultclause  ~ '.*[(].*[)].*' or lower(defaultclause) = 'current_timestamp'` |  |  |
| 122 | · · · `assign` |  |  |  |
| 124 | · · · `assign` |  |  |  |
| 127 | · `raise` |  |  |  |
| 128 | · `dynamic_execute` |  |  |  |
| 131 | `if` | `nullclause is not null` |  |  |
| 132 | · `if` | `lower(nullclause) = 'not null' / lower(nullclause) = 'null'` |  |  |
| 133 | · · `assign` |  |  |  |
| 134 | · · `raise` |  |  |  |
| 135 | · · `dynamic_execute` |  |  |  |
| 137 | · · `assign` |  |  |  |
| 138 | · · `raise` |  |  |  |
| 139 | · · `dynamic_execute` |  |  |  |

