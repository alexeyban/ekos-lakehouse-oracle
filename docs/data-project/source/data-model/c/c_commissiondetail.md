---
title: "C_COMMISSIONDETAIL"
order: 56
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a2baa2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_COMMISSIONDETAIL

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CommissionDetail`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_commissiondetail_id` | numeric(10,0) | PK | yes | Commission Detail |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_commissionamt_id` | numeric(10,0) |  | yes | Commission Amount | [C_COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) |  |  |
| `reference` | character varying(60) |  |  | Reference |  |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `info` | character varying(60) |  |  | Info |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `actualamt` | numeric |  | yes | Actual Amount |  |  |  |
| `convertedamt` | numeric |  | yes | Converted Amount |  |  |  |
| `actualqty` | numeric |  | yes | Actual Quantity |  |  |  |
| `c_commissiondetail_uu` | character varying(36) |  |  | C_CommissionDetail_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_commissiondetail.c_commissiondetail_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) | c_commissiondetail.c_commissionamt_id → c_commissionamt.c_commissionamt_id | CASCADE |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_commissiondetail.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_commissiondetail.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_commissiondetail.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_COMMISSIONAMT ||--o{ C_COMMISSIONDETAIL : ""
  C_CURRENCY ||--o{ C_COMMISSIONDETAIL : ""
  C_INVOICELINE ||--o{ C_COMMISSIONDETAIL : ""
  C_ORDERLINE ||--o{ C_COMMISSIONDETAIL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| routine | `rv_commissionrundetail` | read |  |  |

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | INFO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | REFERENCE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_COMMISSIONDETAIL_UU | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_commissiondetail.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
