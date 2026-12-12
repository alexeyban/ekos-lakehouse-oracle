---
title: "T_FACT_ACCT_HISTORY"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.60697c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# T_FACT_ACCT_HISTORY

Area [T](../../../source/data-model/t/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_T_Fact_Acct_History`, access level 3 - Client - Org.

## Columns

0 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

_None._

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | insert, update |  |  |

## Schema history

112 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-6768 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2026-03-08T23:08 | `modify_column` | GL_Category_ID |
| 2026-03-08T23:08 | `modify_column` | C_SubAcct_ID |
| 2026-03-08T23:08 | `modify_column` | C_UOM_ID |
| 2026-03-08T23:08 | `modify_column` | C_Charge_ID |
| 2026-03-08T23:08 | `modify_column` | C_Campaign_ID |
| 2026-03-08T23:08 | `modify_column` | C_Tax_ID |
| 2026-03-08T23:08 | `drop_constraint` |  |
| 2026-03-08T23:08 | `modify_column` | C_UOM_ID |
| 2026-03-08T23:08 | `modify_column` | User1_ID |
| 2026-03-08T23:08 | `modify_column` | C_Activity_ID |
| 2026-03-08T23:08 | `drop_constraint` |  |
| 2026-03-08T23:08 | `modify_column` | GL_Budget_ID |
| 2026-03-08T23:08 | `modify_column` | M_Warehouse_ID |
| 2026-03-08T23:08 | `modify_column` | A_Asset_ID |
| 2026-03-08T23:08 | `modify_column` | M_AttributeSetInstance_ID |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.t_fact_acct_history.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
