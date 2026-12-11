---
title: "AD_ORGINFO"
order: 93
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7c7125
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ORGINFO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_OrgInfo`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_org_id` | numeric(10,0) | PK | yes | Organization |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `duns` | character varying(11) |  | yes | D-U-N-S |  |  |  |
| `taxid` | character varying(20) |  | yes | Tax ID |  |  |  |
| `pa_goal_id` | numeric(10,0) |  |  |  |  |  |  |
| `supervisor_id` | numeric(10,0) |  |  | Supervisor | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `parent_org_id` | numeric(10,0) |  |  | Parent Organization |  |  |  |
| `ad_orgtype_id` | numeric(10,0) |  |  | Organization Type | [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `transferbank_id` | numeric |  |  | Bank for transfers | [C_BANK](../../../source/data-model/c/c_bank.md) |  |  |
| `transfercashbook_id` | numeric |  |  | CashBook for transfers | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `receiptfootermsg` | character varying(1023) |  |  | Receipt Footer Msg |  |  |  |
| `dropship_warehouse_id` | numeric(10,0) |  |  | Drop Ship Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `c_calendar_id` | numeric(10,0) |  |  | Calendar | [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  |  |
| `logo_id` | numeric(10,0) |  |  | Logo |  |  |  |
| `phone` | character varying(40) |  |  | Phone |  |  |  |
| `phone2` | character varying(40) |  |  | 2nd Phone |  |  |  |
| `fax` | character varying(40) |  |  | Fax |  |  |  |
| `email` | character varying(60) |  |  | EMail Address |  |  |  |
| `ad_orginfo_uu` | character varying(36) |  |  | AD_OrgInfo_UU |  |  |  |
| `timezone` | character varying(60) |  |  | Time Zone |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_orginfo.ad_orginfo_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_orginfo.logo_id → ad_image.ad_image_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_orginfo.ad_org_id → ad_org.ad_org_id | CASCADE |
| [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) | ad_orginfo.ad_orgtype_id → ad_orgtype.ad_orgtype_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_orginfo.supervisor_id → ad_user.ad_user_id | SET NULL |
| [C_BANK](../../../source/data-model/c/c_bank.md) | ad_orginfo.transferbank_id → c_bank.c_bank_id | NO ACTION |
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | ad_orginfo.c_calendar_id → c_calendar.c_calendar_id | NO ACTION |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | ad_orginfo.transfercashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | ad_orginfo.c_location_id → c_location.c_location_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | ad_orginfo.dropship_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_IMAGE ||--o{ AD_ORGINFO : ""
  AD_ORG ||--o{ AD_ORGINFO : ""
  AD_ORGTYPE ||--o{ AD_ORGINFO : ""
  AD_USER ||--o{ AD_ORGINFO : ""
  C_BANK ||--o{ AD_ORGINFO : ""
  C_CALENDAR ||--o{ AD_ORGINFO : ""
  C_CASHBOOK ||--o{ AD_ORGINFO : ""
  C_LOCATION ||--o{ AD_ORGINFO : ""
  M_WAREHOUSE ||--o{ AD_ORGINFO : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.server` | read |  |  |
| routine | `C_ORDER_HEADER_V` | read |  |  |
| routine | `C_ORDER_HEADER_VT` | read |  |  |
| routine | `M_INOUT_HEADER_V` | read |  |  |
| routine | `M_INOUT_HEADER_VT` | read |  |  |
| routine | `ad_org_v` | read |  |  |
| routine | `c_dunning_header_v` | read |  |  |
| routine | `c_dunning_header_vt` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_header_vt` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_order_header_vt` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `c_payselection_check_vt` | read |  |  |
| routine | `c_project_header_v` | read |  |  |
| routine | `c_project_header_vt` | read |  |  |
| routine | `c_rfqresponse_v` | read |  |  |
| routine | `c_rfqresponse_vt` | read |  |  |
| routine | `dd_order_header_v` | read |  |  |
| routine | `dd_order_header_vt` | read |  |  |
| routine | `m_inout_header_v` | read |  |  |
| routine | `m_inout_header_vt` | read |  |  |
| routine | `pp_order_bom_header_v` | read |  |  |
| routine | `pp_order_bom_header_vt` | read |  |  |
| routine | `pp_order_header_v` | read |  |  |
| routine | `pp_order_header_vt` | read |  |  |
| routine | `pp_order_workflow_header_v` | read |  |  |
| routine | `pp_order_workflow_header_vt` | read |  |  |
| routine | `pp_product_bom_header_v` | read |  |  |
| routine | `pp_product_bom_header_vt` | read |  |  |

## Schema history

45 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-01T13:31 | iD11 | `add_column` | TimeZone | IDEMPIERE-5458 |
| 2022-11-01T13:31 | iD11 | `add_column` | TimeZone | IDEMPIERE-5458 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.ReceiptFooterMsg.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_orginfo.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
