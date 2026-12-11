---
title: "M_RMA"
order: 99
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5cba49
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_RMA

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_RMA`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_rma_id` | numeric(10,0) | PK | yes | RMA |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `inout_id` | numeric(10,0) |  | yes | Shipment/Receipt | [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `salesrep_id` | numeric(10,0) |  | yes | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `amt` | numeric |  |  | Amount |  |  |  |
| `m_rmatype_id` | numeric(10,0) |  |  | RMA Type | [M_RMATYPE](../../../source/data-model/m/m_rmatype.md) |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `generateto` | character(1) |  |  | Generate To |  |  |  |
| `ref_rma_id` | numeric(10,0) |  |  | Referenced RMA | [M_RMA](../../../source/data-model/m/m_rma.md) |  |  |
| `m_rma_uu` | character varying(36) |  |  | M_RMA_UU |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `createlinesfrom` | character(1) |  |  | Create lines from |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_rma.m_rma_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_rma.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_rma.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_rma.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_rma.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | m_rma.c_order_id → c_order.c_order_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_rma.inout_id → m_inout.m_inout_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.ref_rma_id → m_rma.m_rma_id | NO ACTION |
| [M_RMATYPE](../../../source/data-model/m/m_rmatype.md) | m_rma.m_rmatype_id → m_rmatype.m_rmatype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.ref_rma_id → m_rma.m_rma_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [M_RMATAX](../../../source/data-model/m/m_rmatax.md) | m_rmatax.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.m_rma_id → m_rma.m_rma_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ M_RMA : ""
  C_BPARTNER ||--o{ M_RMA : ""
  C_CURRENCY ||--o{ M_RMA : ""
  C_DOCTYPE ||--o{ M_RMA : ""
  C_ORDER ||--o{ M_RMA : ""
  M_INOUT ||--o{ M_RMA : ""
  M_RMA ||--o{ C_INVOICE : ""
  M_RMA ||--o{ M_INOUT : ""
  M_RMA ||--o{ M_RMA : ""
  M_RMA ||--o{ M_RMALINE : ""
  M_RMA ||--o{ M_RMATAX : ""
  M_RMA ||--o{ R_REQUEST : ""
  M_RMA ||--o{ R_REQUESTACTION : ""
  M_RMATYPE ||--o{ M_RMA : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `m_inout_candidate_v` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `m_rma_createfrom_v` | read |  |  |

## Schema history

41 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-09-05T12:34 | i9 | `add_column` | CreateLinesFrom | IDEMPIERE-5396 |
| 2022-09-05T12:34 | i9 | `add_column` | CreateLinesFrom | IDEMPIERE-5396 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.M_RMAType_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.m_rma.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
