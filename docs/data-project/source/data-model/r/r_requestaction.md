---
title: "R_REQUESTACTION"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8a59e2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_REQUESTACTION

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_RequestAction`, access level 7 - System - Client - Org.

## Columns

46 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `r_requestaction_id` | Request History | numeric(10,0) | PK | yes |  | Request has been changed |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `r_request_id` | Request | numeric(10,0) | → [R_REQUEST](../../../source/data-model/r/r_request.md) | yes |  | Request from a Business Partner or Prospect |
| `r_group_id` | Group | numeric(10,0) | → [R_GROUP](../../../source/data-model/r/r_group.md) |  |  | Request Group |
| `r_category_id` | Category | numeric(10,0) | → [R_CATEGORY](../../../source/data-model/r/r_category.md) |  |  | Request Category |
| `r_status_id` | Status | numeric(10,0) | → [R_STATUS](../../../source/data-model/r/r_status.md) |  |  | Request Status |
| `r_resolution_id` | Resolution | numeric(10,0) | → [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) |  |  | Request Resolution |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `isescalated` | Escalated | character(1) |  |  | `N` No, `Y` Yes | This request has been escalated |
| `isinvoiced` | Invoiced | character(1) |  |  | `Y` yes, `N` no | Is this invoiced? |
| `confidentialtype` | Confidentiality | character(1) |  |  | `A` Public Information, `C` Partner Confidential, `I` Internal, [1 more](#codes) | Type of Confidentiality |
| `isselfservice` | Self-Service | character(1) |  |  | `N` No, `Y` Yes | This is a Self-Service entry or this entry can be changed via Self-Service |
| `priority` | Priority | character(1) |  |  | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Indicates if this request is of a high, medium or low priority. |
| `priorityuser` | User Importance | character(1) |  |  | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of the issue for the User |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `summary` | Summary | character varying(2000) |  |  |  | Textual summary of this request |
| `datenextaction` | Date Next Action | timestamp without time zone |  |  |  | Date that this request should be acted on |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `r_requesttype_id` | Request Type | numeric(10,0) | → [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  |  | Type of request (e.g. Inquiry, Complaint, ..) |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | Asset used internally or by customers |
| `m_inout_id` | Shipment/Receipt | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  | Material Shipment Document |
| `m_rma_id` | RMA | numeric(10,0) | → [M_RMA](../../../source/data-model/m/m_rma.md) |  |  | Return Material Authorization |
| `nullcolumns` | Null Columns | character varying(255) |  |  |  | Columns with NULL value |
| `taskstatus` | Task Status | character(1) |  |  | `0` 0% Not Started, `2` 20% Started, `4` 40% Busy, [6 more](#codes) | Status of the Task |
| `datecompleteplan` | Complete Plan | timestamp without time zone |  |  |  | Planned Completion Date |
| `qtyplan` | Quantity Plan | numeric |  |  |  | Planned Quantity |
| `qtyspent` | Quantity Used | numeric |  |  |  | Quantity used for this event |
| `startdate` | Start Date | timestamp without time zone |  |  |  | First effective day (inclusive) |
| `enddate` | End Date | timestamp without time zone |  |  |  | Last effective date (inclusive) |
| `datestartplan` | Start Plan | timestamp without time zone |  |  |  | Planned Start Date |
| `qtyinvoiced` | Quantity Invoiced | numeric |  |  |  | Invoiced Quantity |
| `m_productspent_id` | Product Used | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) (code) |  |  | Product/Resource/Service used in Request |
| `r_requestaction_uu` | R_RequestAction_UU | character varying(36) |  |  |  | R_RequestAction_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `r_requestaction.r_requestaction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 18 rows).

| table | columns |
|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | r_requestaction.ad_role_id → ad_role.ad_role_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | r_requestaction.ad_user_id → ad_user.ad_user_id |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | r_requestaction.a_asset_id → a_asset.a_asset_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | r_requestaction.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | r_requestaction.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | r_requestaction.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | r_requestaction.c_order_id → c_order.c_order_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | r_requestaction.c_payment_id → c_payment.c_payment_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | r_requestaction.c_project_id → c_project.c_project_id |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | r_requestaction.m_inout_id → m_inout.m_inout_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | r_requestaction.m_product_id → m_product.m_product_id |
| [M_RMA](../../../source/data-model/m/m_rma.md) | r_requestaction.m_rma_id → m_rma.m_rma_id |
| [R_CATEGORY](../../../source/data-model/r/r_category.md) | r_requestaction.r_category_id → r_category.r_category_id |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_requestaction.r_group_id → r_group.r_group_id |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_requestaction.r_request_id → r_request.r_request_id |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | r_requestaction.r_requesttype_id → r_requesttype.r_requesttype_id |
| [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) | r_requestaction.r_resolution_id → r_resolution.r_resolution_id |
| [R_STATUS](../../../source/data-model/r/r_status.md) | r_requestaction.r_status_id → r_status.r_status_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ROLE ||--o{ R_REQUESTACTION : ""
  AD_USER ||--o{ R_REQUESTACTION : ""
  A_ASSET ||--o{ R_REQUESTACTION : ""
  C_ACTIVITY ||--o{ R_REQUESTACTION : ""
  C_BPARTNER ||--o{ R_REQUESTACTION : ""
  C_INVOICE ||--o{ R_REQUESTACTION : ""
  C_ORDER ||--o{ R_REQUESTACTION : ""
  C_PAYMENT ||--o{ R_REQUESTACTION : ""
  C_PROJECT ||--o{ R_REQUESTACTION : ""
  M_INOUT ||--o{ R_REQUESTACTION : ""
  M_PRODUCT ||--o{ R_REQUESTACTION : ""
  M_RMA ||--o{ R_REQUESTACTION : ""
  R_CATEGORY ||--o{ R_REQUESTACTION : ""
  R_GROUP ||--o{ R_REQUESTACTION : ""
  R_REQUEST ||--o{ R_REQUESTACTION : ""
  R_REQUESTTYPE ||--o{ R_REQUESTACTION : ""
  R_RESOLUTION ||--o{ R_REQUESTACTION : ""
  R_STATUS ||--o{ R_REQUESTACTION : ""
```

## Codes

The values the application's code names for 6 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CONFIDENTIALTYPE` | `A` | Public Information |
| `CONFIDENTIALTYPE` | `C` | Partner Confidential |
| `CONFIDENTIALTYPE` | `I` | Internal |
| `CONFIDENTIALTYPE` | `P` | Private Information |
| `ISESCALATED` | `N` | No |
| `ISESCALATED` | `Y` | Yes |
| `ISSELFSERVICE` | `N` | No |
| `ISSELFSERVICE` | `Y` | Yes |
| `PRIORITY` | `1` | Urgent |
| `PRIORITY` | `3` | High |
| `PRIORITY` | `5` | Medium |
| `PRIORITY` | `7` | Low |
| `PRIORITY` | `9` | Minor |
| `PRIORITYUSER` | `1` | Urgent |
| `PRIORITYUSER` | `3` | High |
| `PRIORITYUSER` | `5` | Medium |
| `PRIORITYUSER` | `7` | Low |
| `PRIORITYUSER` | `9` | Minor |
| `TASKSTATUS` | `0` | 0% Not Started |
| `TASKSTATUS` | `2` | 20% Started |
| `TASKSTATUS` | `4` | 40% Busy |
| `TASKSTATUS` | `6` | 60% Good Progress |
| `TASKSTATUS` | `8` | 80% Nearly Done |
| `TASKSTATUS` | `9` | 90% Finishing |
| `TASKSTATUS` | `A` | 95% Almost Done |
| `TASKSTATUS` | `C` | 99% Cleaning up |
| `TASKSTATUS` | `D` | 100% Complete |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

51 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_requestaction.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
