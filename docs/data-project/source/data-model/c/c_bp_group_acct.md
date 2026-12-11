---
title: "C_BP_GROUP_ACCT"
order: 33
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.aa8b2f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BP_GROUP_ACCT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_Group_Acct`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_acctschema_id` | numeric(10,0) | PK | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `c_bp_group_id` | numeric(10,0) | PK | yes | Business Partner Group | [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_receivable_acct` | numeric(10,0) |  | yes | Customer Receivables |  |  |  |
| `c_prepayment_acct` | numeric(10,0) |  | yes | Customer Prepayment |  |  |  |
| `v_liability_acct` | numeric(10,0) |  | yes | Vendor Liability |  |  |  |
| `v_liability_services_acct` | numeric(10,0) |  |  | Vendor Service Liability |  |  |  |
| `v_prepayment_acct` | numeric(10,0) |  | yes | Vendor Prepayment |  |  |  |
| `paydiscount_exp_acct` | numeric(10,0) |  | yes | Payment Discount Expense |  |  |  |
| `paydiscount_rev_acct` | numeric(10,0) |  | yes | Payment Discount Revenue |  |  |  |
| `writeoff_acct` | numeric(10,0) |  | yes | Write-off |  |  |  |
| `notinvoicedreceipts_acct` | numeric(10,0) |  | yes | Not-invoiced Receipts |  |  |  |
| `unearnedrevenue_acct` | numeric(10,0) |  |  | Unearned Revenue |  |  |  |
| `notinvoicedrevenue_acct` | numeric(10,0) |  |  |  |  |  |  |
| `notinvoicedreceivables_acct` | numeric(10,0) |  |  |  |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `c_receivable_services_acct` | numeric(10,0) |  |  | Receivable Services |  |  |  |
| `c_bp_group_acct_uu` | character varying(36) |  |  | C_BP_Group_Acct_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_bp_group_acct.c_bp_group_acct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_bp_group_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_bp_group_acct.c_bp_group_id → c_bp_group.c_bp_group_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_bp_group_acct.c_receivable_services_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_BP_GROUP_ACCT : ""
  C_BP_GROUP ||--o{ C_BP_GROUP_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_BP_GROUP_ACCT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, insert, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

43 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_Receivable_Services_Acct.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_bp_group_acct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
