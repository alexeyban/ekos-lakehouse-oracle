---
title: "GL_BUDGET"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1709f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_BUDGET

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Budget`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `gl_budget_id` | Budget | numeric(10,0) | yes |  | General Ledger Budget |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `isprimary` | Primary | character(1) | yes | `Y` yes, `N` no | Indicates if this is the primary budget; default `'Y'::bpchar` |
| `budgetstatus` | Budget Status | character(1) |  | `A` Approved, `D` Draft | Indicates the current status of this budget |
| `gl_budget_uu` | GL_Budget_UU | character varying(36) |  |  | GL_Budget_UU; default `NULL::character varying` |

key is given for 1 of 13 rows only: `gl_budget_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `gl_budget.gl_budget_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_budget.gl_budget_isprimary_check` | `isprimary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [GL_BUDGETCONTROL](../../../source/data-model/gl/gl_budgetcontrol.md) | gl_budgetcontrol.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.gl_budget_id → gl_budget.gl_budget_id | SET NULL |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | pa_reportline.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |

```mermaid
erDiagram
  GL_BUDGET ||--o{ FACT_ACCT : ""
  GL_BUDGET ||--o{ FACT_ACCT_SUMMARY : ""
  GL_BUDGET ||--o{ GL_BUDGETCONTROL : ""
  GL_BUDGET ||--o{ GL_JOURNAL : ""
  GL_BUDGET ||--o{ I_FAJOURNAL : ""
  GL_BUDGET ||--o{ I_GLJOURNAL : ""
  GL_BUDGET ||--o{ PA_REPORTCOLUMN : ""
  GL_BUDGET ||--o{ PA_REPORTLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BUDGETSTATUS` | `A` | Approved |
| `BUDGETSTATUS` | `D` | Draft |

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
| routine | `rv_fact_adaxa` | read |  |  |

## Schema history

14 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | GL_BUDGET_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_budget.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
