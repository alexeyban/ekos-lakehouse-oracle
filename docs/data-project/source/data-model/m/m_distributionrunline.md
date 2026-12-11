---
title: "M_DISTRIBUTIONRUNLINE"
order: 32
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.15c179
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_DISTRIBUTIONRUNLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DistributionRunLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_distributionrunline_id` | numeric(10,0) | PK | yes | Distribution Run Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_distributionrun_id` | numeric(10,0) |  | yes | Distribution Run | [M_DISTRIBUTIONRUN](../../../source/data-model/m/m_distributionrun.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_distributionlist_id` | numeric(10,0) |  | yes | Distribution List | [M_DISTRIBUTIONLIST](../../../source/data-model/m/m_distributionlist.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `totalqty` | numeric |  | yes | Total Quantity |  |  |  |
| `minqty` | numeric |  | yes | Minimum Quantity |  |  |  |
| `m_distributionrunline_uu` | character varying(36) |  |  | M_DistributionRunLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_distributionrunline.m_distributionrunline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_DISTRIBUTIONLIST](../../../source/data-model/m/m_distributionlist.md) | m_distributionrunline.m_distributionlist_id → m_distributionlist.m_distributionlist_id | CASCADE |
| [M_DISTRIBUTIONRUN](../../../source/data-model/m/m_distributionrun.md) | m_distributionrunline.m_distributionrun_id → m_distributionrun.m_distributionrun_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_distributionrunline.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `T_DISTRIBUTIONRUNDETAIL` | t_distributionrundetail.m_distributionrunline_id → m_distributionrunline.m_distributionrunline_id | CASCADE |

```mermaid
erDiagram
  M_DISTRIBUTIONLIST ||--o{ M_DISTRIBUTIONRUNLINE : ""
  M_DISTRIBUTIONRUN ||--o{ M_DISTRIBUTIONRUNLINE : ""
  M_DISTRIBUTIONRUNLINE ||--o{ T_DISTRIBUTIONRUNDETAIL : ""
  M_PRODUCT ||--o{ M_DISTRIBUTIONRUNLINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

14 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_DISTRIBUTIONRUNLINE_UU | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_distributionrunline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
