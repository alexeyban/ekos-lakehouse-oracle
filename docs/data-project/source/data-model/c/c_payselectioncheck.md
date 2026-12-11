---
title: "C_PAYSELECTIONCHECK"
order: 128
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.475bb8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYSELECTIONCHECK

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaySelectionCheck`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_payselectioncheck_id` | numeric(10,0) | PK | yes | Pay Selection Check |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_payselection_id` | numeric(10,0) |  | yes | Payment Selection | [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `payamt` | numeric |  | yes | Payment amount |  |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `documentno` | character varying(30) |  |  | Document No |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `paymentrule` | character(1) |  | yes | Payment Rule |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `discountamt` | numeric |  | yes | Discount Amount |  |  |  |
| `isreceipt` | character(1) |  | yes | Receipt |  |  |  |
| `c_bp_bankaccount_id` | numeric(10,0) |  |  | Partner Bank Account | [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) |  |  |
| `isgenerateddraft` | character(1) |  | yes | Generated Draft |  |  |  |
| `c_payselectioncheck_uu` | character varying(36) |  |  | C_PaySelectionCheck_UU |  |  |  |
| `writeoffamt` | numeric |  | yes | Write-off Amount |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_payselectioncheck.c_payselectioncheck_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselectioncheck.c_payselectioncheck_isgenerateddraft_check` | `isgenerateddraft = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_payselectioncheck.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | c_payselectioncheck.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payselectioncheck.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) | c_payselectioncheck.c_payselection_id → c_payselection.c_payselection_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PAYSELECTIONLINE](../../../source/data-model/c/c_payselectionline.md) | c_payselectionline.c_payselectioncheck_id → c_payselectioncheck.c_payselectioncheck_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ C_PAYSELECTIONCHECK : ""
  C_BP_BANKACCOUNT ||--o{ C_PAYSELECTIONCHECK : ""
  C_PAYMENT ||--o{ C_PAYSELECTIONCHECK : ""
  C_PAYSELECTION ||--o{ C_PAYSELECTIONCHECK : ""
  C_PAYSELECTIONCHECK ||--o{ C_PAYSELECTIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `c_payselection_check_vt` | read |  |  |

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PAYSELECTIONCHECK_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_payselectioncheck.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
