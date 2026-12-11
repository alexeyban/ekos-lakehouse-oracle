---
title: "C_POS"
order: 133
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.93e05e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_POS

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POS`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_pos_id` | numeric(10,0) | PK | yes | POS Terminal |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `salesrep_id` | numeric(10,0) |  | yes | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `m_pricelist_id` | numeric(10,0) |  | yes | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `c_cashbook_id` | numeric(10,0) |  |  | Cash Book | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `printername` | character varying(60) |  |  | Printer Name |  |  |  |
| `c_poskeylayout_id` | numeric(10,0) |  |  | POS Key Layout | [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) |  |  |
| `ismodifyprice` | character(1) |  | yes | Modify Price |  |  |  |
| `c_bpartnercashtrx_id` | numeric(10,0) |  |  | Template B.Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `cashdrawer` | character varying(120) |  |  | Cash Drawer |  |  |  |
| `c_bankaccount_id` | numeric(10,0) |  |  | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `c_pos_uu` | character varying(36) |  |  | C_POS_UU |  |  |  |
| `osk_keylayout_id` | numeric(10,0) |  |  | On Screen Keyboard layout | [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) |  |  |
| `osnp_keylayout_id` | numeric(10,0) |  |  | On Screen Number Pad layout | [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) |  |  |
| `autologoutdelay` | numeric(10,0) |  |  | Auto Logout Delay |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_pos.c_pos_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_pos.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_pos.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_pos.c_bpartnercashtrx_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | c_pos.c_cashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_pos.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) | c_pos.c_poskeylayout_id → c_poskeylayout.c_poskeylayout_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_pos.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | c_pos.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_pos.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
