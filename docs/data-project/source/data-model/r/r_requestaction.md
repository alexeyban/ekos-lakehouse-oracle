---
title: "R_REQUESTACTION"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ddc176
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# R_REQUESTACTION

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_RequestAction`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `r_requestaction_id` | numeric(10,0) | PK | yes | Request History |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `r_request_id` | numeric(10,0) |  | yes | Request | [R_REQUEST](../../../source/data-model/r/r_request.md) |  |  |
| `r_group_id` | numeric(10,0) |  |  | Group | [R_GROUP](../../../source/data-model/r/r_group.md) |  |  |
| `r_category_id` | numeric(10,0) |  |  | Category | [R_CATEGORY](../../../source/data-model/r/r_category.md) |  |  |
| `r_status_id` | numeric(10,0) |  |  | Status | [R_STATUS](../../../source/data-model/r/r_status.md) |  |  |
| `r_resolution_id` | numeric(10,0) |  |  | Resolution | [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `isescalated` | character(1) |  |  | Escalated |  |  |  |
| `isinvoiced` | character(1) |  |  | Invoiced |  |  |  |
| `confidentialtype` | character(1) |  |  | Confidentiality |  |  |  |
| `isselfservice` | character(1) |  |  | Self-Service |  |  |  |
| `priority` | character(1) |  |  | Priority |  |  |  |
| `priorityuser` | character(1) |  |  | User Importance |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `summary` | character varying(2000) |  |  | Summary |  |  |  |
| `datenextaction` | timestamp without time zone |  |  | Date Next Action |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `r_requesttype_id` | numeric(10,0) |  |  | Request Type | [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  |  |
| `a_asset_id` | numeric(10,0) |  |  | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `m_inout_id` | numeric(10,0) |  |  | Shipment/Receipt | [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  |
| `m_rma_id` | numeric(10,0) |  |  | RMA | [M_RMA](../../../source/data-model/m/m_rma.md) |  |  |
| `nullcolumns` | character varying(255) |  |  | Null Columns |  |  |  |
| `taskstatus` | character(1) |  |  | Task Status |  |  |  |
| `datecompleteplan` | timestamp without time zone |  |  | Complete Plan |  |  |  |
| `qtyplan` | numeric |  |  | Quantity Plan |  |  |  |
| `qtyspent` | numeric |  |  | Quantity Used |  |  |  |
| `startdate` | timestamp without time zone |  |  | Start Date |  |  |  |
| `enddate` | timestamp without time zone |  |  | End Date |  |  |  |
| `datestartplan` | timestamp without time zone |  |  | Start Plan |  |  |  |
| `qtyinvoiced` | numeric |  |  | Quantity Invoiced |  |  |  |
| `m_productspent_id` | numeric(10,0) |  |  | Product Used | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `r_requestaction_uu` | character varying(36) |  |  | R_RequestAction_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `r_requestaction.r_requestaction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | r_requestaction.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | r_requestaction.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | r_requestaction.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | r_requestaction.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | r_requestaction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | r_requestaction.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | r_requestaction.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | r_requestaction.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | r_requestaction.c_project_id → c_project.c_project_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | r_requestaction.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | r_requestaction.m_product_id → m_product.m_product_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | r_requestaction.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [R_CATEGORY](../../../source/data-model/r/r_category.md) | r_requestaction.r_category_id → r_category.r_category_id | NO ACTION |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_requestaction.r_group_id → r_group.r_group_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_requestaction.r_request_id → r_request.r_request_id | NO ACTION |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | r_requestaction.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |
| [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) | r_requestaction.r_resolution_id → r_resolution.r_resolution_id | NO ACTION |
| [R_STATUS](../../../source/data-model/r/r_status.md) | r_requestaction.r_status_id → r_status.r_status_id | NO ACTION |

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.r_requestaction.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
