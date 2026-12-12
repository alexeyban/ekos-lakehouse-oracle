---
title: "M_COSTELEMENT"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f64389
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_COSTELEMENT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_CostElement`, access level 2 - Client.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `m_costelement_id` | Cost Element | numeric(10,0) | yes |  | Product Cost Element |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `costelementtype` | Cost Element Type | character(1) | yes | `B` Burden (M.Overhead), `M` Material, `O` Overhead, [2 more](#codes) | Type of Cost Element |
| `costingmethod` | Costing Method | character(1) |  | `A` Average PO, `F` Fifo, `I` Average Invoice, [6 more](#codes) | Indicates how Costs will be calculated |
| `iscalculated` | Calculated | character(1) | yes | `Y` yes, `N` no | The value is calculated by the system; default `'N'::bpchar` |
| `m_costelement_uu` | M_CostElement_UU | character varying(36) |  |  | M_CostElement_UU; default `NULL::character varying` |

key is given for 1 of 14 rows only: `m_costelement_id` (PK).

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COSTELEMENTTYPE` | `B` | Burden (M.Overhead) |
| `COSTELEMENTTYPE` | `M` | Material |
| `COSTELEMENTTYPE` | `O` | Overhead |
| `COSTELEMENTTYPE` | `R` | Resource |
| `COSTELEMENTTYPE` | `X` | Outside Processing |
| `COSTINGMETHOD` | `A` | Average PO |
| `COSTINGMETHOD` | `F` | Fifo |
| `COSTINGMETHOD` | `I` | Average Invoice |
| `COSTINGMETHOD` | `L` | Lifo |
| `COSTINGMETHOD` | `S` | Standard Costing |
| `COSTINGMETHOD` | `U` | User Defined |
| `COSTINGMETHOD` | `i` | Last Invoice |
| `COSTINGMETHOD` | `p` | Last PO Price |
| `COSTINGMETHOD` | `x` | _ |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| routine | `rv_cost` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_costelement.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
