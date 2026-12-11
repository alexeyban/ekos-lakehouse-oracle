---
title: "R_REQUEST"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b49062
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# R_REQUEST

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_Request`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `r_request_id` | numeric(10,0) | PK | yes | Request |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `r_requesttype_id` | numeric(10,0) |  | yes | Request Type | [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  |  |
| `r_group_id` | numeric(10,0) |  |  | Group | [R_GROUP](../../../source/data-model/r/r_group.md) |  |  |
| `r_category_id` | numeric(10,0) |  |  | Category | [R_CATEGORY](../../../source/data-model/r/r_category.md) |  |  |
| `r_status_id` | numeric(10,0) |  |  | Status | [R_STATUS](../../../source/data-model/r/r_status.md) |  |  |
| `r_resolution_id` | numeric(10,0) |  |  | Resolution | [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) |  |  |
| `r_requestrelated_id` | numeric(10,0) |  |  | Related Request | [R_REQUEST](../../../source/data-model/r/r_request.md) |  |  |
| `priority` | character(1) |  | yes | Priority |  |  |  |
| `priorityuser` | character(1) |  |  | User Importance |  |  |  |
| `duetype` | character(1) |  | yes | Due type |  |  |  |
| `summary` | character varying(2000) |  | yes | Summary |  |  |  |
| `confidentialtype` | character(1) |  | yes | Confidentiality |  |  |  |
| `isescalated` | character(1) |  | yes | Escalated |  |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `salesrep_id` | numeric(10,0) |  | yes | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `datelastaction` | timestamp without time zone |  |  | Date Last Action |  |  |  |
| `datelastalert` | timestamp without time zone |  |  | Last Alert |  |  |  |
| `lastresult` | character varying(2000) |  |  | Last Result |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `isinvoiced` | character(1) |  | yes | Invoiced |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `a_asset_id` | numeric(10,0) |  |  | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `m_inout_id` | numeric(10,0) |  |  | Shipment/Receipt | [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  |
| `m_rma_id` | numeric(10,0) |  |  | RMA | [M_RMA](../../../source/data-model/m/m_rma.md) |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `requestamt` | numeric |  | yes | Request Amount |  |  |  |
| `r_mailtext_id` | numeric(10,0) |  |  | Mail Template | [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  |
| `result` | character varying(2000) |  |  | Result |  |  |  |
| `confidentialtypeentry` | character(1) |  | yes | Entry Confidentiality |  |  |  |
| `r_standardresponse_id` | numeric(10,0) |  |  | Standard Response | [R_STANDARDRESPONSE](../../../source/data-model/r/r_standardresponse.md) |  |  |
| `nextaction` | character(1) |  |  | Next action |  |  |  |
| `datenextaction` | timestamp without time zone |  |  | Date Next Action |  |  |  |
| `starttime` | timestamp without time zone |  |  | Start Time |  |  |  |
| `endtime` | timestamp without time zone |  |  | End Time |  |  |  |
| `qtyspent` | numeric |  |  | Quantity Used |  |  |  |
| `qtyinvoiced` | numeric |  |  | Quantity Invoiced |  |  |  |
| `m_productspent_id` | numeric(10,0) |  |  | Product Used | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `startdate` | timestamp without time zone |  |  | Start Date |  |  |  |
| `closedate` | timestamp without time zone |  |  | Close Date |  |  |  |
| `c_invoicerequest_id` | numeric(10,0) |  |  | Request Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `m_changerequest_id` | numeric(10,0) |  |  | Change Request | [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) |  |  |
| `taskstatus` | character(1) |  |  | Task Status |  |  |  |
| `qtyplan` | numeric |  |  | Quantity Plan |  |  |  |
| `datecompleteplan` | timestamp without time zone |  |  | Complete Plan |  |  |  |
| `datestartplan` | timestamp without time zone |  |  | Start Plan |  |  |  |
| `m_fixchangenotice_id` | numeric(10,0) |  |  | Fixed in | [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  |
| `r_request_uu` | character varying(36) |  |  | R_Request_UU |  |  |  |
| `record_uu` | character varying(36) |  |  | Record UUID |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | r_request.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | r_request.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | r_request.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | r_request.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | r_request.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | r_request.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | r_request.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | r_request.c_invoicerequest_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | r_request.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | r_request.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | r_request.c_project_id → c_project.c_project_id | NO ACTION |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | r_request.m_fixchangenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) | r_request.m_changerequest_id → m_changerequest.m_changerequest_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | r_request.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | r_request.m_product_id → m_product.m_product_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | r_request.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [R_CATEGORY](../../../source/data-model/r/r_category.md) | r_request.r_category_id → r_category.r_category_id | NO ACTION |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_request.r_group_id → r_group.r_group_id | NO ACTION |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | r_request.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.r_requestrelated_id → r_request.r_request_id | NO ACTION |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | r_request.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |
| [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) | r_request.r_resolution_id → r_resolution.r_resolution_id | NO ACTION |
| [R_STANDARDRESPONSE](../../../source/data-model/r/r_standardresponse.md) | r_request.r_standardresponse_id → r_standardresponse.r_standardresponse_id | NO ACTION |
| [R_STATUS](../../../source/data-model/r/r_status.md) | r_request.r_status_id → r_status.r_status_id | NO ACTION |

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
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.server` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `r_request_v` | read |  |  |
| routine | `rv_requestupdates` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.r_request.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
