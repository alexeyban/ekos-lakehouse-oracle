---
title: "AD_ORGINFO"
order: 93
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7bef1d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ORGINFO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_OrgInfo`, access level 7 - System - Client - Org.

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_org_id` | Organization | numeric(10,0) | PK → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  | Location or Address |
| `duns` | D-U-N-S | character varying(11) |  | yes | Dun &amp; Bradstreet Number |
| `taxid` | Tax ID | character varying(20) |  | yes | Tax Identification |
| `pa_goal_id` |  | numeric(10,0) |  |  |  |
| `supervisor_id` | Supervisor | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | Supervisor for this user/organization - used for escalation and approval |
| `parent_org_id` | Parent Organization | numeric(10,0) |  |  | Parent (superior) Organization |
| `ad_orgtype_id` | Organization Type | numeric(10,0) | → [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) |  | Organization Type |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) (code) |  | Storage Warehouse and Service Point |
| `transferbank_id` | Bank for transfers | numeric | → [C_BANK](../../../source/data-model/c/c_bank.md) |  | Bank account depending on currency will be used from this bank for doing transfers |
| `transfercashbook_id` | CashBook for transfers | numeric | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  | CashBook for transfers |
| `receiptfootermsg` | Receipt Footer Msg | character varying(1023) |  |  | This message will be displayed at the bottom of a receipt when doing a sales or purchase |
| `dropship_warehouse_id` | Drop Ship Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  | The (logical) warehouse to use for recording drop ship receipts and shipments. |
| `c_calendar_id` | Calendar | numeric(10,0) | → [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  | Accounting Calendar Name |
| `logo_id` | Logo | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  | Logo; default `NULL::numeric` |
| `phone` | Phone | character varying(40) |  |  | Identifies a telephone number; ⚠️ may hold personal data (phone); default `NULL::character varying` |
| `phone2` | 2nd Phone | character varying(40) |  |  | Identifies an alternate telephone number.; ⚠️ may hold personal data (phone); default `NULL::character varying` |
| `fax` | Fax | character varying(40) |  |  | Facsimile number; default `NULL::character varying` |
| `email` | EMail Address | character varying(60) |  |  | Electronic Mail Address; ⚠️ may hold personal data (email); default `NULL::character varying` |
| `ad_orginfo_uu` | AD_OrgInfo_UU | character varying(36) |  |  | AD_OrgInfo_UU; default `NULL::character varying` |
| `timezone` | Time Zone | character varying(60) |  |  | Time zone name; default `NULL::character varying` |

values is given for 1 of 27 rows only: `isactive` (`Y` yes, `N` no).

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.server` | read |
| routine | `C_ORDER_HEADER_V` | read |
| routine | `C_ORDER_HEADER_VT` | read |
| routine | `M_INOUT_HEADER_V` | read |
| routine | `M_INOUT_HEADER_VT` | read |
| routine | `ad_org_v` | read |
| routine | `c_dunning_header_v` | read |
| routine | `c_dunning_header_vt` | read |
| routine | `c_invoice_header_v` | read |
| routine | `c_invoice_header_vt` | read |
| routine | `c_order_header_v` | read |
| routine | `c_order_header_vt` | read |
| routine | `c_payselection_check_v` | read |
| routine | `c_payselection_check_vt` | read |
| routine | `c_project_header_v` | read |
| routine | `c_project_header_vt` | read |
| routine | `c_rfqresponse_v` | read |
| routine | `c_rfqresponse_vt` | read |
| routine | `dd_order_header_v` | read |
| routine | `dd_order_header_vt` | read |
| routine | `m_inout_header_v` | read |
| routine | `m_inout_header_vt` | read |
| routine | `pp_order_bom_header_v` | read |
| routine | `pp_order_bom_header_vt` | read |
| routine | `pp_order_header_v` | read |
| routine | `pp_order_header_vt` | read |
| routine | `pp_order_workflow_header_v` | read |
| routine | `pp_order_workflow_header_vt` | read |
| routine | `pp_product_bom_header_v` | read |
| routine | `pp_product_bom_header_vt` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_orginfo.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
