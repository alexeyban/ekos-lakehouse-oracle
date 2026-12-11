---
title: "FACT_RECONCILIATION"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.13f63a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# FACT_RECONCILIATION

Area [FACT](../../../source/data-model/fact/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_Fact_Reconciliation`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `matchcode` | character varying(60) |  |  | Match Code |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `fact_acct_id` | numeric(10,0) |  | yes | Accounting Fact | [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) |  |  |
| `fact_reconciliation_id` | numeric(10,0) | PK | yes | Accounting Fact Reconciliation |  |  |  |
| `fact_reconciliation_uu` | character varying(36) |  |  | Fact_Reconciliation_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `fact_reconciliation.fact_reconciliation_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_reconciliation.fact_acct_id → fact_acct.fact_acct_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  FACT_ACCT ||--o{ FACT_RECONCILIATION : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, insert, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-01-08T19:23 | iD13 | `create_index` |  | IDEMPIERE-6811 |
| 2026-01-08T19:23 | iD13 | `create_index` |  | IDEMPIERE-6811 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FACT_RECONCILIATION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MATCHCODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

## Notes

<!-- ekos:manual id="table.fact_reconciliation.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
