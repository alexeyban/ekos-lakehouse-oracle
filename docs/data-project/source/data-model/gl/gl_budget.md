---
title: "GL_BUDGET"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.098689
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_BUDGET

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Budget`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_budget_id` | numeric(10,0) | PK | yes | Budget |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isprimary` | character(1) |  | yes | Primary |  |  |  |
| `budgetstatus` | character(1) |  |  | Budget Status |  |  |  |
| `gl_budget_uu` | character varying(36) |  |  | GL_Budget_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.gl_budget.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
