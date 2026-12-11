---
title: "C_PAYSELECTION"
order: 127
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.23024b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYSELECTION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaySelection`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_payselection_id` | numeric(10,0) | PK | yes | Payment Selection |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(120) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_bankaccount_id` | numeric(10,0) |  | yes | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `paydate` | timestamp without time zone |  | yes | Payment date |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `totalamt` | numeric |  | yes | Total Amount |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_payselection_uu` | character varying(36) |  |  | C_PaySelection_UU |  |  |  |
| `isonepaymentperinvoice` | character(1) |  |  | One Payment Per Invoice |  |  |  |
| `reversepreparepayment` | character(1) |  |  | Reverse Prepare Payment |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_payselection.c_payselection_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselection.c_payselection_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselection.c_payselection_isonepaymentperinvoice_check` | `isonepaymentperinvoice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselection.c_payselection_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_payselection.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) | c_payselectioncheck.c_payselection_id → c_payselection.c_payselection_id | NO ACTION |
| [C_PAYSELECTIONLINE](../../../source/data-model/c/c_payselectionline.md) | c_payselectionline.c_payselection_id → c_payselection.c_payselection_id | CASCADE |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.c_payselection_id → c_payselection.c_payselection_id | NO ACTION |

```mermaid
erDiagram
  C_BANKACCOUNT ||--o{ C_PAYSELECTION : ""
  C_PAYSELECTION ||--o{ C_PAYSELECTIONCHECK : ""
  C_PAYSELECTION ||--o{ C_PAYSELECTIONLINE : ""
  C_PAYSELECTION ||--o{ HR_PROCESS : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | update |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `c_payselection_check_vt` | read |  |  |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-01-27T15:30 | i9 | `add_column` | ReversePreparePayment | IDEMPIERE-5170 |
| 2022-01-27T15:30 | i9 | `add_column` | ReversePreparePayment | IDEMPIERE-5170 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PAYSELECTION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Processing.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_payselection.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
