---
title: "U_POSTERMINAL"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fe548f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# U_POSTERMINAL

Area [U](../../../source/data-model/u/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_U_POSTerminal`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `autolock` | character(1) |  | yes | Auto Lock |  |  |  |
| `card_bankaccount_id` | numeric(10,0) |  |  | Card Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `cardtransferbankaccount_id` | numeric(10,0) |  |  | Transfer Card trx to | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `cardtransfercashbook_id` | numeric(10,0) |  |  | Transfer Card trx to | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `cardtransfertype` | character(1) |  |  | Card Transfer Type |  |  |  |
| `cashbooktransfertype` | character(1) |  | yes | Cash Book Transfer Type |  |  |  |
| `cashtransferbankaccount_id` | numeric(10,0) |  |  | Transfer Cash trx to | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `cashtransfercashbook_id` | numeric(10,0) |  |  | Transfer Cash trx to | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `c_cashbook_id` | numeric(10,0) |  | yes | Cash Book | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `c_cashbpartner_id` | numeric(10,0) |  | yes | Cash BPartner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `check_bankaccount_id` | numeric(10,0) |  |  | Check Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `checktransferbankaccount_id` | numeric(10,0) |  |  | Transfer Check trx to | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `checktransfercashbook_id` | numeric(10,0) |  |  | Transfer Check trx to | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `checktransfertype` | character(1) |  |  | Check Transfer Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `c_templatebpartner_id` | numeric(10,0) |  |  | Template BPartner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `lastlocktime` | timestamp without time zone |  |  | Last Lock Time |  |  |  |
| `locked` | character(1) |  |  | Locked |  |  |  |
| `locktime` | numeric(10,0) |  |  | Lock Time |  |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `po_pricelist_id` | numeric(10,0) |  |  | Purchase Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `printername` | character varying(60) |  |  | Printer Name |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `so_pricelist_id` | numeric(10,0) |  |  | Sales Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `unlockingtime` | timestamp without time zone |  |  | Unlocking Time |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `u_posterminal_id` | numeric(10,0) | PK | yes | POS Terminal |  |  |  |
| `value` | character varying(40) |  |  | Search Key |  |  |  |
| `u_posterminal_uu` | character varying(36) |  |  | U_POSTerminal_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `u_posterminal.u_posterminal_autolock_check` | `autolock = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `u_posterminal.u_posterminal_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `u_posterminal.u_posterminal_locked_check` | `locked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | u_posterminal.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | u_posterminal.card_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | u_posterminal.c_cashbpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | u_posterminal.cardtransfercashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | u_posterminal.po_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | u_posterminal.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ U_POSTERMINAL : ""
  C_BANKACCOUNT ||--o{ U_POSTERMINAL : ""
  C_BPARTNER ||--o{ U_POSTERMINAL : ""
  C_CASHBOOK ||--o{ U_POSTERMINAL : ""
  M_PRICELIST ||--o{ U_POSTERMINAL : ""
  M_WAREHOUSE ||--o{ U_POSTERMINAL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

60 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.u_posterminal.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
