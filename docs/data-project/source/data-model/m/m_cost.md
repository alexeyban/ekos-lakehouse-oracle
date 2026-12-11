---
title: "M_COST"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6c7b7c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_COST

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Cost`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) | PK | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) | PK | yes | Organization |  |  |  |
| `m_product_id` | numeric(10,0) | PK | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_costtype_id` | numeric(10,0) | PK | yes | Cost Type | [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) |  |  |
| `c_acctschema_id` | numeric(10,0) | PK | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `m_costelement_id` | numeric(10,0) | PK | yes | Cost Element | [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) | PK | yes | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `currentcostprice` | numeric |  | yes | Current Cost Price |  |  |  |
| `currentqty` | numeric |  | yes | Current Quantity |  |  |  |
| `cumulatedamt` | numeric |  |  | Accumulated Amt |  |  |  |
| `cumulatedqty` | numeric |  |  | Accumulated Qty |  |  |  |
| `futurecostprice` | numeric |  |  | Future Cost Price |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `percent` | numeric(10,0) |  |  | Percent |  |  |  |
| `currentcostpricell` | numeric |  |  | Current Cost Price Lower Level |  |  |  |
| `futurecostpricell` | numeric |  |  | Future Cost Price Lower Level |  |  |  |
| `iscostfrozen` | character(1) |  |  | Cost Frozen |  |  |  |
| `m_cost_uu` | character varying(36) |  |  | M_Cost_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `rv_cost` | read |  |  |
| routine | `rv_costsummary` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.CurrentCostPriceLL.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.FutureCostPrice.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.m_cost.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
