---
title: "A_DEPRECIATION_ENTRY"
order: 30
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.07e9f1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_DEPRECIATION_ENTRY

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Entry`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_depreciation_entry_id` | numeric(10,0) | PK | yes | Depreciation Entry |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `a_entry_type` | character varying(3) |  |  | Entry Type |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `c_period_id` | numeric(10,0) |  | yes | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datedoc` | timestamp without time zone |  | yes | Document Date |  |  |  |
| `documentno` | character varying(60) |  | yes | Document No |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `gl_category_id` | numeric(10,0) |  |  |  |  |  |  |
| `description` | character varying(510) |  |  | Description |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_depreciation_entry_uu` | character varying(36) |  |  | A_Depreciation_Entry_UU |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_entry.a_depreciation_entry_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_entry.a_depreciation_entry_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_depreciation_entry.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | a_depreciation_entry.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | a_depreciation_entry.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_depreciation_entry.c_period_id → c_period.c_period_id | NO ACTION |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | a_depreciation_entry.gl_category_id → gl_category.gl_category_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | a_depreciation_exp.a_depreciation_entry_id → a_depreciation_entry.a_depreciation_entry_id | NO ACTION |

```mermaid
erDiagram
  A_DEPRECIATION_ENTRY ||--o{ A_DEPRECIATION_EXP : ""
  C_ACCTSCHEMA ||--o{ A_DEPRECIATION_ENTRY : ""
  C_CURRENCY ||--o{ A_DEPRECIATION_ENTRY : ""
  C_DOCTYPE ||--o{ A_DEPRECIATION_ENTRY : ""
  C_PERIOD ||--o{ A_DEPRECIATION_ENTRY : ""
  GL_CATEGORY ||--o{ A_DEPRECIATION_ENTRY : ""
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

53 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.a_depreciation_entry.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
