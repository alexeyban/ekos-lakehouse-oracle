---
title: "GL_BUDGETCONTROL"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.10e3e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_BUDGETCONTROL

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_BudgetControl`, access level 2 - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `gl_budgetcontrol_id` | Budget Control | numeric(10,0) | PK | yes |  | Budget Control |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes |  | Rules for accounting |
| `gl_budget_id` | Budget | numeric(10,0) | → [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | yes |  | General Ledger Budget |
| `commitmenttype` | Commitment Type | character(1) |  | yes | `A` PO/SO Commitment &amp; Reservation, `B` PO Commitment &amp; Reservation, `C` PO Commitment only, [3 more](#codes) | Create Commitment and/or Reservations for Budget Control |
| `isbeforeapproval` | Before Approval | character(1) |  | yes | `Y` yes, `N` no | The Check is before the (manual) approval; default `'N'::bpchar` |
| `budgetcontrolscope` | Control Scope | character(1) |  | yes | `P` Period only, `T` Total, `Y` Year To Date | Scope of the Budget Control |
| `gl_budgetcontrol_uu` | GL_BudgetControl_UU | character varying(36) |  |  |  | GL_BudgetControl_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `gl_budgetcontrol.gl_budgetcontrol_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_budgetcontrol.gl_budgetcontrol_isbeforeapproval_check` | `isbeforeapproval = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | gl_budgetcontrol.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | gl_budgetcontrol.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ GL_BUDGETCONTROL : ""
  GL_BUDGET ||--o{ GL_BUDGETCONTROL : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BUDGETCONTROLSCOPE` | `P` | Period only |
| `BUDGETCONTROLSCOPE` | `T` | Total |
| `BUDGETCONTROLSCOPE` | `Y` | Year To Date |
| `COMMITMENTTYPE` | `A` | PO/SO Commitment &amp; Reservation |
| `COMMITMENTTYPE` | `B` | PO Commitment &amp; Reservation |
| `COMMITMENTTYPE` | `C` | PO Commitment only |
| `COMMITMENTTYPE` | `N` | None |
| `COMMITMENTTYPE` | `O` | PO/SO Commitment |
| `COMMITMENTTYPE` | `S` | SO Commitment only |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_budgetcontrol.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
