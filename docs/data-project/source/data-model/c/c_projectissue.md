---
title: "C_PROJECTISSUE"
order: 139
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f8c3f5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PROJECTISSUE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ProjectIssue`, access level 3 - Client - Org.

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_projectissue_id` | Project Issue | numeric(10,0) | PK | yes |  | Project Issues (Material, Labor) |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) | yes |  | Financial Project |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `0` |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) | yes |  | Warehouse Locator |
| `movementqty` | Movement Quantity | numeric |  | yes |  | Quantity of a product moved.; default `0` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `movementdate` | Movement Date | timestamp without time zone |  | yes |  | Date a product was moved in or out of inventory |
| `s_timeexpenseline_id` | Expense Line | numeric(10,0) | → [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) |  |  | Time and Expense Report Line |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `c_projectissue_uu` | C_ProjectIssue_UU | character varying(36) |  |  |  | C_ProjectIssue_UU; default `NULL::character varying` |
| `reversal_id` | Reversal ID | numeric(10,0) | → [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  |  | ID of document reversal |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character varying(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_projectissue.c_projectissue_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_projectissue.c_projectissue_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 7 rows).

| table | columns |
|---|---|
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_projectissue.c_project_id → c_project.c_project_id |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.reversal_id → c_projectissue.c_projectissue_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | c_projectissue.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | c_projectissue.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | c_projectissue.m_locator_id → m_locator.m_locator_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_projectissue.m_product_id → m_product.m_product_id |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | c_projectissue.s_timeexpenseline_id → s_timeexpenseline.s_timeexpenseline_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.reversal_id → c_projectissue.c_projectissue_id | NO ACTION |
| [C_PROJECTISSUEMA](../../../source/data-model/c/c_projectissuema.md) | c_projectissuema.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.c_projectissue_id → c_projectissue.c_projectissue_id | CASCADE |

```mermaid
erDiagram
  C_PROJECT ||--o{ C_PROJECTISSUE : ""
  C_PROJECTISSUE ||--o{ C_PROJECTISSUE : ""
  C_PROJECTISSUE ||--o{ C_PROJECTISSUEMA : ""
  C_PROJECTISSUE ||--o{ C_PROJECTLINE : ""
  C_PROJECTISSUE ||--o{ M_COSTDETAIL : ""
  C_PROJECTISSUE ||--o{ M_TRANSACTION : ""
  C_PROJECTISSUE ||--o{ T_TRANSACTION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_PROJECTISSUE : ""
  M_INOUTLINE ||--o{ C_PROJECTISSUE : ""
  M_LOCATOR ||--o{ C_PROJECTISSUE : ""
  M_PRODUCT ||--o{ C_PROJECTISSUE : ""
  S_TIMEEXPENSELINE ||--o{ C_PROJECTISSUE : ""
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

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| routine | `m_transaction_v` | read |
| routine | `rv_projectlineissue` | read |
| routine | `rv_transaction` | read |
| routine | `rv_unposted` | read |

## Schema history

34 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-08-17T20:01 | i8.2z | `add_column` | IDEMPIERE-3494 |

column is given for 1 of 15 rows only: 2021-08-17T20:01 i8.2z (DocStatus).

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_projectissue.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
