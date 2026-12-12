---
title: "C_POS"
order: 133
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3160c6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_POS

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POS`, access level 2 - Client.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_pos_id` | POS Terminal | numeric(10,0) | PK | yes | Point of Sales Terminal |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | Sales Representative or Company Agent |
| `m_pricelist_id` | Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | yes | Unique identifier of a Price List |
| `c_cashbook_id` | Cash Book | numeric(10,0) | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  | Cash Book for recording petty cash transactions |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes | Storage Warehouse and Service Point |
| `printername` | Printer Name | character varying(60) |  |  | Name of the Printer |
| `c_poskeylayout_id` | POS Key Layout | numeric(10,0) | → [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) |  | POS Function Key Layout |
| `ismodifyprice` | Modify Price | character(1) |  | yes | Allow modifying the price; default `'N'::bpchar` |
| `c_bpartnercashtrx_id` | Template B.Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Business Partner used for creating new Business Partners on the fly |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  | Document type or rules |
| `cashdrawer` | Cash Drawer | character varying(120) |  |  | Cash Drawer |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  | Account at the Bank |
| `c_pos_uu` | C_POS_UU | character varying(36) |  |  | C_POS_UU; default `NULL::character varying` |
| `osk_keylayout_id` | On Screen Keyboard layout | numeric(10,0) | → [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) (code) |  | The key layout to use for on screen keyboard for text fields.; default `NULL::numeric` |
| `osnp_keylayout_id` | On Screen Number Pad layout | numeric(10,0) | → [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) (code) |  | The key layout to use for on screen number pad for numeric fields.; default `NULL::numeric` |
| `autologoutdelay` | Auto Logout Delay | numeric(10,0) |  |  | Automatically logout if terminal inactive for this period; default `NULL::numeric` |

values is given for 2 of 26 rows only: `isactive` (`Y` yes, `N` no); `ismodifyprice` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_pos.c_pos_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_pos.salesrep_id → ad_user.ad_user_id |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_pos.c_bankaccount_id → c_bankaccount.c_bankaccount_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_pos.c_bpartnercashtrx_id → c_bpartner.c_bpartner_id |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | c_pos.c_cashbook_id → c_cashbook.c_cashbook_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_pos.c_doctype_id → c_doctype.c_doctype_id |
| [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) | c_pos.c_poskeylayout_id → c_poskeylayout.c_poskeylayout_id |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_pos.m_pricelist_id → m_pricelist.m_pricelist_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | c_pos.m_warehouse_id → m_warehouse.m_warehouse_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_pos_id → c_pos.c_pos_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ C_POS : ""
  C_BANKACCOUNT ||--o{ C_POS : ""
  C_BPARTNER ||--o{ C_POS : ""
  C_CASHBOOK ||--o{ C_POS : ""
  C_DOCTYPE ||--o{ C_POS : ""
  C_POS ||--o{ C_ORDER : ""
  C_POSKEYLAYOUT ||--o{ C_POS : ""
  M_PRICELIST ||--o{ C_POS : ""
  M_WAREHOUSE ||--o{ C_POS : ""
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

46 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_pos.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
