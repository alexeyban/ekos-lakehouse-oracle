---
title: "M_COSTELEMENT"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0d1c9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_COSTELEMENT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_CostElement`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_costelement_id` | numeric(10,0) | PK | yes | Cost Element |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `costelementtype` | character(1) |  | yes | Cost Element Type |  |  |  |
| `costingmethod` | character(1) |  |  | Costing Method |  |  |  |
| `iscalculated` | character(1) |  | yes | Calculated |  |  |  |
| `m_costelement_uu` | character varying(36) |  |  | M_CostElement_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_costelement.m_costelement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_costelement.m_costelement_iscalculated_check` | `iscalculated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_LANDEDCOST](../../../source/data-model/c/c_landedcost.md) | c_landedcost.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [C_LANDEDCOSTALLOCATION](../../../source/data-model/c/c_landedcostallocation.md) | c_landedcostallocation.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [C_ORDERLANDEDCOST](../../../source/data-model/c/c_orderlandedcost.md) | c_orderlandedcost.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_COST](../../../source/data-model/m/m_cost.md) | m_cost.m_costelement_id → m_costelement.m_costelement_id | CASCADE |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_COSTHISTORY](../../../source/data-model/m/m_costhistory.md) | m_costhistory.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_COSTQUEUE](../../../source/data-model/m/m_costqueue.md) | m_costqueue.m_costelement_id → m_costelement.m_costelement_id | CASCADE |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | pp_order_cost.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| `T_INVENTORYVALUE` | t_inventoryvalue.m_costelement_id → m_costelement.m_costelement_id | CASCADE |

```mermaid
erDiagram
  M_COSTELEMENT ||--o{ C_LANDEDCOST : ""
  M_COSTELEMENT ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_COSTELEMENT ||--o{ C_ORDERLANDEDCOST : ""
  M_COSTELEMENT ||--o{ M_COST : ""
  M_COSTELEMENT ||--o{ M_COSTDETAIL : ""
  M_COSTELEMENT ||--o{ M_COSTHISTORY : ""
  M_COSTELEMENT ||--o{ M_COSTQUEUE : ""
  M_COSTELEMENT ||--o{ PP_ORDER_COST : ""
  M_COSTELEMENT ||--o{ T_INVENTORYVALUE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `rv_cost` | read |  |  |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_COSTELEMENT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_costelement.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
