---
title: "R_REQUEST"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d2b79a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_REQUEST

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_Request`, access level 7 - System - Client - Org.

## Columns

66 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `r_request_id` | Request | numeric(10,0) | PK | yes |  | Request from a Business Partner or Prospect |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `r_requesttype_id` | Request Type | numeric(10,0) | → [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | yes |  | Type of request (e.g. Inquiry, Complaint, ..) |
| `r_group_id` | Group | numeric(10,0) | → [R_GROUP](../../../source/data-model/r/r_group.md) |  |  | Request Group |
| `r_category_id` | Category | numeric(10,0) | → [R_CATEGORY](../../../source/data-model/r/r_category.md) |  |  | Request Category |
| `r_status_id` | Status | numeric(10,0) | → [R_STATUS](../../../source/data-model/r/r_status.md) |  |  | Request Status |
| `r_resolution_id` | Resolution | numeric(10,0) | → [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) |  |  | Request Resolution |
| `r_requestrelated_id` | Related Request | numeric(10,0) | → [R_REQUEST](../../../source/data-model/r/r_request.md) |  |  | Related Request (Master Issue, ..) |
| `priority` | Priority | character(1) |  | yes | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Indicates if this request is of a high, medium or low priority. |
| `priorityuser` | User Importance | character(1) |  |  | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of the issue for the User |
| `duetype` | Due type | character(1) |  | yes | `3` Overdue, `5` Due, `7` Scheduled | Status of the next action for this Request |
| `summary` | Summary | character varying(2000) |  | yes |  | Textual summary of this request |
| `confidentialtype` | Confidentiality | character(1) |  | yes | `A` Public Information, `C` Partner Confidential, `I` Internal, [1 more](#codes) | Type of Confidentiality; default `'C'::bpchar` |
| `isescalated` | Escalated | character(1) |  | yes | `Y` yes, `N` no | This request has been escalated; default `'N'::bpchar` |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'N'::bpchar` |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) | yes |  | Sales Representative or Company Agent |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `datelastaction` | Date Last Action | timestamp without time zone |  |  |  | Date this request was last acted on |
| `datelastalert` | Last Alert | timestamp without time zone |  |  |  | Date when last alert were sent |
| `lastresult` | Last Result | character varying(2000) |  |  |  | Result of last contact |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `isinvoiced` | Invoiced | character(1) |  | yes | `Y` yes, `N` no | Is this invoiced?; default `'N'::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) (code) |  |  | Invoice Identifier |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | Asset used internally or by customers |
| `m_inout_id` | Shipment/Receipt | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  | Material Shipment Document |
| `m_rma_id` | RMA | numeric(10,0) | → [M_RMA](../../../source/data-model/m/m_rma.md) |  |  | Return Material Authorization |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  |  |  | Direct internal record ID |
| `requestamt` | Request Amount | numeric |  | yes |  | Amount associated with this request; default `0` |
| `r_mailtext_id` | Mail Template | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  | Text templates for mailings |
| `result` | Result | character varying(2000) |  |  |  | Result of the action taken |
| `confidentialtypeentry` | Entry Confidentiality | character(1) |  | yes | `A` Public Information, `C` Partner Confidential, `I` Internal, [1 more](#codes) | Confidentiality of the individual entry |
| `r_standardresponse_id` | Standard Response | numeric(10,0) | → [R_STANDARDRESPONSE](../../../source/data-model/r/r_standardresponse.md) |  |  | Request Standard Response |
| `nextaction` | Next action | character(1) |  |  | `F` Follow up, `N` None | Next Action to be taken |
| `datenextaction` | Date Next Action | timestamp without time zone |  |  |  | Date that this request should be acted on |
| `starttime` | Start Time | timestamp without time zone |  |  |  | Time started |
| `endtime` | End Time | timestamp without time zone |  |  |  | End of the time span |
| `qtyspent` | Quantity Used | numeric |  |  |  | Quantity used for this event; default `0` |
| `qtyinvoiced` | Quantity Invoiced | numeric |  |  |  | Invoiced Quantity; default `0` |
| `m_productspent_id` | Product Used | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) (code) |  |  | Product/Resource/Service used in Request |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `startdate` | Start Date | timestamp without time zone |  |  |  | First effective day (inclusive) |
| `closedate` | Close Date | timestamp without time zone |  |  |  | Close Date |
| `c_invoicerequest_id` | Request Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | The generated invoice for this request |
| `m_changerequest_id` | Change Request | numeric(10,0) | → [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) |  |  | BOM (Engineering) Change Request |
| `taskstatus` | Task Status | character(1) |  |  | `0` 0% Not Started, `2` 20% Started, `4` 40% Busy, [6 more](#codes) | Status of the Task |
| `qtyplan` | Quantity Plan | numeric |  |  |  | Planned Quantity |
| `datecompleteplan` | Complete Plan | timestamp without time zone |  |  |  | Planned Completion Date |
| `datestartplan` | Start Plan | timestamp without time zone |  |  |  | Planned Start Date |
| `m_fixchangenotice_id` | Fixed in | numeric(10,0) | → [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  | Fixed in Change Notice |
| `r_request_uu` | R_Request_UU | character varying(36) |  |  |  | R_Request_UU; default `NULL::character varying` |
| `record_uu` | Record UUID | character varying(36) |  |  |  | Record UUID; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `r_request.r_request_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `r_request.r_request_isescalated_check` | `isescalated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `r_request.r_request_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `r_request.r_request_isselfservice_check` | `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `r_request.r_request_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 24 rows).

| table | columns |
|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | r_request.ad_role_id → ad_role.ad_role_id |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | r_request.ad_table_id → ad_table.ad_table_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | r_request.ad_user_id → ad_user.ad_user_id |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | r_request.a_asset_id → a_asset.a_asset_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | r_request.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | r_request.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | r_request.c_campaign_id → c_campaign.c_campaign_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | r_request.c_invoicerequest_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | r_request.c_order_id → c_order.c_order_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | r_request.c_payment_id → c_payment.c_payment_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | r_request.c_project_id → c_project.c_project_id |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | r_request.m_fixchangenotice_id → m_changenotice.m_changenotice_id |
| [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) | r_request.m_changerequest_id → m_changerequest.m_changerequest_id |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | r_request.m_inout_id → m_inout.m_inout_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | r_request.m_product_id → m_product.m_product_id |
| [M_RMA](../../../source/data-model/m/m_rma.md) | r_request.m_rma_id → m_rma.m_rma_id |
| [R_CATEGORY](../../../source/data-model/r/r_category.md) | r_request.r_category_id → r_category.r_category_id |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_request.r_group_id → r_group.r_group_id |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | r_request.r_mailtext_id → r_mailtext.r_mailtext_id |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.r_requestrelated_id → r_request.r_request_id |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | r_request.r_requesttype_id → r_requesttype.r_requesttype_id |
| [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) | r_request.r_resolution_id → r_resolution.r_resolution_id |
| [R_STANDARDRESPONSE](../../../source/data-model/r/r_standardresponse.md) | r_request.r_standardresponse_id → r_standardresponse.r_standardresponse_id |
| [R_STATUS](../../../source/data-model/r/r_status.md) | r_request.r_status_id → r_status.r_status_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ISSUE](../../../source/data-model/ad/ad_issue.md) | ad_issue.r_request_id → r_request.r_request_id | SET NULL |
| [R_ISSUEKNOWN](../../../source/data-model/r/r_issueknown.md) | r_issueknown.r_request_id → r_request.r_request_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.r_requestrelated_id → r_request.r_request_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.r_request_id → r_request.r_request_id | NO ACTION |
| [R_REQUESTUPDATE](../../../source/data-model/r/r_requestupdate.md) | r_requestupdate.r_request_id → r_request.r_request_id | NO ACTION |
| [R_REQUESTUPDATES](../../../source/data-model/r/r_requestupdates.md) | r_requestupdates.r_request_id → r_request.r_request_id | NO ACTION |

```mermaid
erDiagram
  AD_ROLE ||--o{ R_REQUEST : ""
  AD_TABLE ||--o{ R_REQUEST : ""
  AD_USER ||--o{ R_REQUEST : ""
  A_ASSET ||--o{ R_REQUEST : ""
  C_ACTIVITY ||--o{ R_REQUEST : ""
  C_BPARTNER ||--o{ R_REQUEST : ""
  C_CAMPAIGN ||--o{ R_REQUEST : ""
  C_INVOICE ||--o{ R_REQUEST : ""
  C_ORDER ||--o{ R_REQUEST : ""
  C_PAYMENT ||--o{ R_REQUEST : ""
  C_PROJECT ||--o{ R_REQUEST : ""
  M_CHANGENOTICE ||--o{ R_REQUEST : ""
  M_CHANGEREQUEST ||--o{ R_REQUEST : ""
  M_INOUT ||--o{ R_REQUEST : ""
  M_PRODUCT ||--o{ R_REQUEST : ""
  M_RMA ||--o{ R_REQUEST : ""
  R_CATEGORY ||--o{ R_REQUEST : ""
  R_GROUP ||--o{ R_REQUEST : ""
  R_MAILTEXT ||--o{ R_REQUEST : ""
  R_REQUEST ||--o{ AD_ISSUE : ""
  R_REQUEST ||--o{ R_ISSUEKNOWN : ""
  R_REQUEST ||--o{ R_REQUEST : ""
  R_REQUEST ||--o{ R_REQUESTACTION : ""
  R_REQUEST ||--o{ R_REQUESTUPDATE : ""
  R_REQUEST ||--o{ R_REQUESTUPDATES : ""
  R_REQUESTTYPE ||--o{ R_REQUEST : ""
  R_RESOLUTION ||--o{ R_REQUEST : ""
  R_STANDARDRESPONSE ||--o{ R_REQUEST : ""
  R_STATUS ||--o{ R_REQUEST : ""
```

## Codes

The values the application's code names for 7 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CONFIDENTIALTYPE` | `A` | Public Information |
| `CONFIDENTIALTYPE` | `C` | Partner Confidential |
| `CONFIDENTIALTYPE` | `I` | Internal |
| `CONFIDENTIALTYPE` | `P` | Private Information |
| `CONFIDENTIALTYPEENTRY` | `A` | Public Information |
| `CONFIDENTIALTYPEENTRY` | `C` | Partner Confidential |
| `CONFIDENTIALTYPEENTRY` | `I` | Internal |
| `CONFIDENTIALTYPEENTRY` | `P` | Private Information |
| `DUETYPE` | `3` | Overdue |
| `DUETYPE` | `5` | Due |
| `DUETYPE` | `7` | Scheduled |
| `NEXTACTION` | `F` | Follow up |
| `NEXTACTION` | `N` | None |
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

declared: read (all 6 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.server` |
| component | `org.adempiere.ui.zk` |
| routine | `r_request_v` |
| routine | `rv_requestupdates` |

## Schema history

91 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-07-22T13:26 | iD13 | `modify_column` | SalesRep_ID | IDEMPIERE-7065 |
| 2026-07-22T13:26 | iD13 | `modify_column` | SalesRep_ID | IDEMPIERE-7065 |
| 2026-07-22T13:26 | iD13 | `modify_column` | SalesRep_ID | IDEMPIERE-7065 |
| 2026-07-22T13:26 | iD13 | `modify_column` | SalesRep_ID | IDEMPIERE-7065 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2023-06-24T11:43 | iD11 | `create_index` |  |  |
| 2023-06-24T11:43 | iD11 | `add_column` | Record_UU |  |
| 2023-06-24T11:43 | iD11 | `add_column` | Record_UU |  |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_request.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
