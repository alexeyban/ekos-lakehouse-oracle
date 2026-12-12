---
title: "M_MATCHPO"
order: 53
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9c6d05
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_MATCHPO

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_MatchPO`, access level 3 - Client - Org.

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_matchpo_id` | Match PO | numeric(10,0) | PK | yes |  | Match Purchase Order to Shipment/Receipt and Invoice |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | yes |  | Sales Order Line |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  | Invoice Detail Line |
| `datetrx` | Transaction Date | timestamp without time zone |  | yes |  | Transaction Date |
| `qty` | Quantity | numeric |  | yes |  | Quantity; default `0` |
| `processing` | Process Now | character(1) |  | yes | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `documentno` | Document No | character varying(30) |  |  |  | Document sequence number of the document |
| `dateacct` | Account Date | timestamp without time zone |  |  |  | Accounting Date |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance |
| `pricematchdifference` | Price Match Difference | numeric |  |  |  | Difference between Purchase and Invoice Price per matched line |
| `isapproved` | Approved | character(1) |  |  | `Y` yes, `N` no | Indicates if this document requires approval; default `'Y'::bpchar` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `m_matchpo_uu` | M_MatchPO_UU | character varying(36) |  |  |  | M_MatchPO_UU; default `NULL::character varying` |
| `reversal_id` | Reversal ID | numeric(10,0) | → [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) (code) |  |  | ID of document reversal; default `NULL::numeric` |
| `ref_matchpo_id` | Referenced Match PO | numeric(10,0) | → [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) |  |  | Referenced Match PO; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_matchpo.m_matchpo_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_matchpo.m_matchpo_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | m_matchpo.c_invoiceline_id → c_invoiceline.c_invoiceline_id |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_matchpo.c_orderline_id → c_orderline.c_orderline_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_matchpo.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_matchpo.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.ref_matchpo_id → m_matchpo.m_matchpo_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_matchpo.m_product_id → m_product.m_product_id |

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `rv_unposted` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_matchpo.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
