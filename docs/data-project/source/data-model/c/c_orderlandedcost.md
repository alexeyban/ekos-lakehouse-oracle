---
title: "C_ORDERLANDEDCOST"
order: 112
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5e12ca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ORDERLANDEDCOST

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_OrderLandedCost`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_orderlandedcost_id` | numeric(10,0) | PK | yes | Estimated Landed Cost |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_orderlandedcost_uu` | character varying(36) |  |  | C_OrderLandedCost_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `landedcostdistribution` | character(1) |  | yes | Cost Distribution |  |  |  |
| `m_costelement_id` | numeric(10,0) |  | yes | Cost Element | [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_order_id` | numeric(10,0) |  | yes | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `amt` | numeric |  | yes | Amount |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_orderlandedcost.c_orderlandedcost_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_orderlandedcost.c_orderlandedcost_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_orderlandedcost.c_order_id → c_order.c_order_id | NO ACTION |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | c_orderlandedcost.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ORDERLANDEDCOSTALLOCATION](../../../source/data-model/c/c_orderlandedcostallocation.md) | c_orderlandedcostallocation.c_orderlandedcost_id → c_orderlandedcost.c_orderlandedcost_id | NO ACTION |

```mermaid
erDiagram
  C_ORDER ||--o{ C_ORDERLANDEDCOST : ""
  C_ORDERLANDEDCOST ||--o{ C_ORDERLANDEDCOSTALLOCATION : ""
  M_COSTELEMENT ||--o{ C_ORDERLANDEDCOST : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

50 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_ORDERLANDEDCOST_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2013-10-31T19:19 | i1.0z | `add_constraint` |  |  |

## Notes

<!-- ekos:manual id="table.c_orderlandedcost.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
