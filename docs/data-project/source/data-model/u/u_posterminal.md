---
title: "U_POSTERMINAL"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bbcc59
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# U_POSTERMINAL

Area [U](../../../source/data-model/u/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_U_POSTerminal`, access level 1 - Org.

## Columns

37 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant; default `NULL::numeric` |
| `autolock` | Auto Lock | character(1) |  | yes | `Y` yes, `N` no | Whether to automatically lock the terminal when till is closed; default `'N'::bpchar` |
| `card_bankaccount_id` | Card Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  | Bank Account on which card transactions will be processed |
| `cardtransferbankaccount_id` | Transfer Card trx to | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) (code) |  |  | Bank account on which to transfer Card transactions |
| `cardtransfercashbook_id` | Transfer Card trx to | numeric(10,0) | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  | Cash Book on which to transfer all Card transactions |
| `cardtransfertype` | Card Transfer Type | character(1) |  |  | `B` Bank Account, `C` CashBook | Card Transfer Type |
| `cashbooktransfertype` | Cash Book Transfer Type | character(1) |  | yes | `B` Bank Account, `C` CashBook | Where the money in the cash book should be transferred to. Either a Bank Account or another Cash Book |
| `cashtransferbankaccount_id` | Transfer Cash trx to | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) (code) |  |  | Bank Account on which to transfer all Cash transactions |
| `cashtransfercashbook_id` | Transfer Cash trx to | numeric(10,0) | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) (code) |  |  | Cash Book on which to transfer all Cash transactions |
| `c_cashbook_id` | Cash Book | numeric(10,0) | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) (code) | yes |  | Cash Book for recording petty cash transactions |
| `c_cashbpartner_id` | Cash BPartner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | BPartner to be used for Cash transactions |
| `check_bankaccount_id` | Check Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) (code) |  |  | Bank Account to be used for processing Check transactions |
| `checktransferbankaccount_id` | Transfer Check trx to | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) (code) |  |  | Bank account on which to transfer Check transactions |
| `checktransfercashbook_id` | Transfer Check trx to | numeric(10,0) | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) (code) |  |  | Cash Book on which to transfer all Check transactions |
| `checktransfertype` | Check Transfer Type | character(1) |  |  | `B` Bank Account, `C` CashBook | Check Transfer Type |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `c_templatebpartner_id` | Template BPartner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | BPartner that is to be used as template when new customers are created |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `lastlocktime` | Last Lock Time | timestamp without time zone |  |  |  | Last time at which the terminal was locked |
| `locked` | Locked | character(1) |  |  | `Y` yes, `N` no | Whether the terminal is locked; default `'N'::bpchar` |
| `locktime` | Lock Time | numeric(10,0) |  |  |  | Time in minutes the terminal should be kept in a locked state. |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  | Storage Warehouse and Service Point |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity |
| `po_pricelist_id` | Purchase Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  | Price List used by this Business Partner |
| `printername` | Printer Name | character varying(60) |  |  |  | Name of the Printer |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | Sales Representative or Company Agent |
| `so_pricelist_id` | Sales Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) (code) |  |  | Sales Price List |
| `unlockingtime` | Unlocking Time | timestamp without time zone |  |  |  | Time at which the terminal should be unlocked |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  |  | User who updated this records |
| `u_posterminal_id` | POS Terminal | numeric(10,0) | PK | yes |  | POS Terminal |
| `value` | Search Key | character varying(40) |  |  |  | Search key for the record in the format required - must be unique |
| `u_posterminal_uu` | U_POSTerminal_UU | character varying(36) |  |  |  | U_POSTerminal_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `u_posterminal.u_posterminal_autolock_check` | `autolock = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `u_posterminal.u_posterminal_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `u_posterminal.u_posterminal_locked_check` | `locked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | u_posterminal.salesrep_id → ad_user.ad_user_id |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | u_posterminal.card_bankaccount_id → c_bankaccount.c_bankaccount_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | u_posterminal.c_cashbpartner_id → c_bpartner.c_bpartner_id |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | u_posterminal.cardtransfercashbook_id → c_cashbook.c_cashbook_id |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | u_posterminal.po_pricelist_id → m_pricelist.m_pricelist_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | u_posterminal.m_warehouse_id → m_warehouse.m_warehouse_id |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CARDTRANSFERTYPE` | `B` | Bank Account |
| `CARDTRANSFERTYPE` | `C` | CashBook |
| `CASHBOOKTRANSFERTYPE` | `B` | Bank Account |
| `CASHBOOKTRANSFERTYPE` | `C` | CashBook |
| `CHECKTRANSFERTYPE` | `B` | Bank Account |
| `CHECKTRANSFERTYPE` | `C` | CashBook |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

60 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.u_posterminal.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
