---
title: "M_RMA"
order: 99
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a9c979
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_RMA

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_RMA`, access level 1 - Org.

## Columns

31 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_rma_id` | RMA | numeric(10,0) | PK | yes |  | Return Material Authorization |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `inout_id` | Shipment/Receipt | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) | yes |  | MaterialShipment Document |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | Sales Representative or Company Agent |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `amt` | Amount | numeric |  |  |  | Amount |
| `m_rmatype_id` | RMA Type | numeric(10,0) | → [M_RMATYPE](../../../source/data-model/m/m_rmatype.md) |  |  | Return Material Authorization Type |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'Y'::bpchar` |
| `generateto` | Generate To | character(1) |  |  |  | Generate To |
| `ref_rma_id` | Referenced RMA | numeric(10,0) | → [M_RMA](../../../source/data-model/m/m_rma.md) |  |  | Referenced RMA; default `NULL::numeric` |
| `m_rma_uu` | M_RMA_UU | character varying(36) |  |  |  | M_RMA_UU; default `NULL::character varying` |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document; default `NULL::bpchar` |
| `createlinesfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `m_rma.m_rma_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_rma.salesrep_id → ad_user.ad_user_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_rma.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_rma.c_currency_id → c_currency.c_currency_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_rma.c_doctype_id → c_doctype.c_doctype_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | m_rma.c_order_id → c_order.c_order_id |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_rma.inout_id → m_inout.m_inout_id |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.ref_rma_id → m_rma.m_rma_id |
| [M_RMATYPE](../../../source/data-model/m/m_rmatype.md) | m_rma.m_rmatype_id → m_rmatype.m_rmatype_id |

**Declared — referenced by**

on delete: NO ACTION (all 7 rows).

| table | columns |
|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.m_rma_id → m_rma.m_rma_id |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.m_rma_id → m_rma.m_rma_id |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.ref_rma_id → m_rma.m_rma_id |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.m_rma_id → m_rma.m_rma_id |
| [M_RMATAX](../../../source/data-model/m/m_rmatax.md) | m_rmatax.m_rma_id → m_rma.m_rma_id |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.m_rma_id → m_rma.m_rma_id |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.m_rma_id → m_rma.m_rma_id |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| routine | `c_invoice_candidate_v` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `m_inout_candidate_v` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `m_rma_createfrom_v` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_rma.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
