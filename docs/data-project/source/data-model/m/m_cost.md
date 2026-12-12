---
title: "M_COST"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.719a29
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_COST

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Cost`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | PK → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | PK → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `m_product_id` | Product | numeric(10,0) | PK → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `m_costtype_id` | Cost Type | numeric(10,0) | PK → [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | yes | Type of Cost (e.g. Current, Plan, Future) |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | PK → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `m_costelement_id` | Cost Element | numeric(10,0) | PK → [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | yes | Product Cost Element |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | PK → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | yes | Product Attribute Set Instance |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `currentcostprice` | Current Cost Price | numeric |  | yes | The currently used cost price |
| `currentqty` | Current Quantity | numeric |  | yes | Current Quantity; default `0` |
| `cumulatedamt` | Accumulated Amt | numeric |  |  | Total Amount; default `0` |
| `cumulatedqty` | Accumulated Qty | numeric |  |  | Total Quantity; default `0` |
| `futurecostprice` | Future Cost Price | numeric |  |  | Future Cost Price |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `percent` | Percent | numeric(10,0) |  |  | Percentage; default `0` |
| `currentcostpricell` | Current Cost Price Lower Level | numeric |  |  | Current Price Lower Level Is the sum of the costs of the components of this product manufactured for this level.; default `0` |
| `futurecostpricell` | Future Cost Price Lower Level | numeric |  |  | Future Cost Price Lower Level |
| `iscostfrozen` | Cost Frozen | character(1) |  |  | Indicated that the Standard Cost is frozen; default `'N'::bpchar` |
| `m_cost_uu` | M_Cost_UU | character varying(36) |  |  | M_Cost_UU; default `NULL::character varying` |

values is given for 2 of 23 rows only: `isactive` (`Y` yes, `N` no); `iscostfrozen` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_cost.m_cost_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_cost.m_cost_iscostfrozen_check` | `iscostfrozen = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_cost.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_cost.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | m_cost.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_cost.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | m_cost.m_costelement_id → m_costelement.m_costelement_id | CASCADE |
| [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | m_cost.m_costtype_id → m_costtype.m_costtype_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_cost.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_COST : ""
  AD_ORG ||--o{ M_COST : ""
  C_ACCTSCHEMA ||--o{ M_COST : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COST : ""
  M_COSTELEMENT ||--o{ M_COST : ""
  M_COSTTYPE ||--o{ M_COST : ""
  M_PRODUCT ||--o{ M_COST : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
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

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| routine | `rv_cost` | read |
| routine | `rv_costsummary` | read |

## Schema history

22 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.CurrentCostPriceLL.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.FutureCostPrice.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_cost.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
