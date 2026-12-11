---
title: "C_PAYMENTTERM"
order: 123
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4da0ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYMENTTERM

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentTerm`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_paymentterm_id` | numeric(10,0) | PK | yes | Payment Term |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `documentnote` | character varying(2000) |  |  | Document Note |  |  |  |
| `afterdelivery` | character(1) |  | yes | After Delivery |  |  |  |
| `isduefixed` | character(1) |  | yes | Fixed due date |  |  |  |
| `netdays` | numeric(10,0) |  | yes | Net Days |  |  |  |
| `gracedays` | numeric(10,0) |  | yes | Grace Days |  |  |  |
| `fixmonthcutoff` | numeric(10,0) |  |  | Fix month cutoff |  |  |  |
| `fixmonthday` | numeric(10,0) |  |  | Fix month day |  |  |  |
| `fixmonthoffset` | numeric(10,0) |  |  | Fix month offset |  |  |  |
| `discountdays` | numeric(10,0) |  | yes | Discount Days |  |  |  |
| `discount` | numeric |  | yes | Discount % |  |  |  |
| `discountdays2` | numeric(10,0) |  | yes | Discount Days 2 |  |  |  |
| `discount2` | numeric |  | yes | Discount 2 % |  |  |  |
| `isnextbusinessday` | character(1) |  |  | Next Business Day |  |  |  |
| `isdefault` | character(1) |  |  | Default |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `netday` | character(1) |  |  | Net Day |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `paymenttermusage` | character(1) |  | yes | Payment Term Usage |  |  |  |
| `c_paymentterm_uu` | character varying(36) |  |  | C_PaymentTerm_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_paymentterm.c_paymentterm_afterdelivery_check` | `afterdelivery = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentterm.c_paymentterm_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentterm.c_paymentterm_isduefixed_check` | `isduefixed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentterm.c_paymentterm_isnextbusinessday_check` | `isnextbusinessday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | c_dunninglevel.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_PAYMENTTERM_TRL](../../../source/data-model/c/c_paymentterm_trl.md) | c_paymentterm_trl.c_paymentterm_id → c_paymentterm.c_paymentterm_id | CASCADE |
| [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) | c_payschedule.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_WITHHOLDING](../../../source/data-model/c/c_withholding.md) | c_withholding.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| `I_INVOICE` | i_invoice.c_paymentterm_id → c_paymentterm.c_paymentterm_id | SET NULL |
| `I_ORDER` | i_order.c_paymentterm_id → c_paymentterm.c_paymentterm_id | SET NULL |
| [W_STORE](../../../source/data-model/w/w_store.md) | w_store.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |

```mermaid
erDiagram
  C_PAYMENTTERM ||--o{ C_BPARTNER : ""
  C_PAYMENTTERM ||--o{ C_DUNNINGLEVEL : ""
  C_PAYMENTTERM ||--o{ C_INVOICE : ""
  C_PAYMENTTERM ||--o{ C_ORDER : ""
  C_PAYMENTTERM ||--o{ C_PAYMENTTERM_TRL : ""
  C_PAYMENTTERM ||--o{ C_PAYSCHEDULE : ""
  C_PAYMENTTERM ||--o{ C_PROJECT : ""
  C_PAYMENTTERM ||--o{ C_WITHHOLDING : ""
  C_PAYMENTTERM ||--o{ I_INVOICE : ""
  C_PAYMENTTERM ||--o{ I_ORDER : ""
  C_PAYMENTTERM ||--o{ W_STORE : ""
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
| component | `org.adempiere.base` | read, insert |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `C_ORDER_HEADER_V` | read |  |  |
| routine | [adempiere.paymenttermduedate](../../../source/logic/adempiere.paymenttermduedate.md) | read |  |  |
| routine | `c_dunning_line_v` | read |  |  |
| routine | `c_dunning_line_vt` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_header_vt` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_order_header_vt` | read |  |  |
| routine | `c_project_header_v` | read |  |  |
| routine | `c_project_header_vt` | read |  |  |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) | read |  |  |
| routine | [paymenttermDiscount](../../../source/logic/paymenttermdiscount.md) | read |  |  |
| routine | [paymenttermDueDate](../../../source/logic/paymenttermduedate.md) | read |  |  |
| routine | [paymenttermDueDays](../../../source/logic/paymenttermduedays.md) | read |  |  |
| routine | [paymenttermduedate](../../../source/logic/paymenttermduedate.md) | read |  |  |
| routine | `rv_openitem` | read |  |  |
| routine | `rv_openitemtodate` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_paymentterm.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
