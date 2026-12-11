---
title: "M_MATCHPO"
order: 53
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c8c13c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_MATCHPO

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_MatchPO`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_matchpo_id` | numeric(10,0) | PK | yes | Match PO |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_orderline_id` | numeric(10,0) |  | yes | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `datetrx` | timestamp without time zone |  | yes | Transaction Date |  |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `documentno` | character varying(30) |  |  | Document No |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `pricematchdifference` | numeric |  |  | Price Match Difference |  |  |  |
| `isapproved` | character(1) |  |  | Approved |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `m_matchpo_uu` | character varying(36) |  |  | M_MatchPO_UU |  |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) |  |  |
| `ref_matchpo_id` | numeric(10,0) |  |  | Referenced Match PO | [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_matchpo.m_matchpo_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_matchpo.m_matchpo_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | m_matchpo.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_matchpo.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_matchpo.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_matchpo.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.ref_matchpo_id → m_matchpo.m_matchpo_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_matchpo.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.ref_matchpo_id → m_matchpo.m_matchpo_id | NO ACTION |

```mermaid
erDiagram
  C_INVOICELINE ||--o{ M_MATCHPO : ""
  C_ORDERLINE ||--o{ M_MATCHPO : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MATCHPO : ""
  M_INOUTLINE ||--o{ M_MATCHPO : ""
  M_MATCHPO ||--o{ M_MATCHPO : ""
  M_PRODUCT ||--o{ M_MATCHPO : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `rv_unposted` | read |  |  |

## Schema history

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_MATCHPO_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.DateAcct.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.M_InOutLine_ID.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.M_Product_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.m_matchpo.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
