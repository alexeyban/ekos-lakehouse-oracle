---
title: "T_FACT_ACCT_HISTORY"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.28c087
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# T_FACT_ACCT_HISTORY

Area [T](../../../source/data-model/t/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_T_Fact_Acct_History`, access level 3 - Client - Org.

## Columns

_None._

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | insert, update |  |  |

## Schema history

112 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-03-08T23:08 | iD13 | `modify_column` | GL_Category_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | C_SubAcct_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | C_UOM_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | C_Charge_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | C_Campaign_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | C_Tax_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `drop_constraint` |  | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | C_UOM_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | User1_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | C_Activity_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `drop_constraint` |  | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | GL_Budget_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | M_Warehouse_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | A_Asset_ID | IDEMPIERE-6768 |
| 2026-03-08T23:08 | iD13 | `modify_column` | M_AttributeSetInstance_ID | IDEMPIERE-6768 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

## Notes

<!-- ekos:manual id="table.t_fact_acct_history.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
