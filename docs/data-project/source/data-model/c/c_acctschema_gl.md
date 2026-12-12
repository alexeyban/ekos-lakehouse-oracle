---
title: "C_ACCTSCHEMA_GL"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c67432
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ACCTSCHEMA_GL

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema_GL`, access level 2 - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | yes |  | Rules for accounting |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `usesuspensebalancing` | Use Suspense Balancing | character(1) | yes | `Y` yes, `N` no | Use Suspense Balancing; default `'Y'::bpchar` |
| `suspensebalancing_acct` | Suspense Balancing Acct | numeric(10,0) |  |  | Suspense Balancing Acct |
| `usesuspenseerror` | Use Suspense Error | character(1) | yes | `Y` yes, `N` no | Use Suspense Error; default `'Y'::bpchar` |
| `suspenseerror_acct` |  | numeric(10,0) |  |  |  |
| `usecurrencybalancing` | Use Currency Balancing | character(1) | yes | `Y` yes, `N` no | Use Currency Balancing; default `'Y'::bpchar` |
| `currencybalancing_acct` | Currency Balancing Acct | numeric(10,0) |  |  | Account used when a currency is out of balance |
| `retainedearning_acct` |  | numeric(10,0) |  |  |  |
| `incomesummary_acct` |  | numeric(10,0) |  |  |  |
| `intercompanydueto_acct` | Intercompany Due To Acct | numeric(10,0) | yes |  | Intercompany Due To / Payable Account |
| `intercompanyduefrom_acct` | Intercompany Due From Acct | numeric(10,0) | yes |  | Intercompany Due From / Receivables Account |
| `ppvoffset_acct` | PPV Offset | numeric(10,0) | yes |  | Purchase Price Variance Offset Account |
| `commitmentoffset_acct` | Commitment Offset | numeric(10,0) | yes |  | Budgetary Commitment Offset Account |
| `commitmentoffsetsales_acct` | Commitment Offset Sales | numeric(10,0) | yes |  | Budgetary Commitment Offset Account for Sales |
| `c_acctschema_gl_uu` | C_AcctSchema_GL_UU | character varying(36) |  |  | C_AcctSchema_GL_UU; default `NULL::character varying` |

key is given for 2 of 22 rows only: `c_acctschema_id` (PK → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md)); `commitmentoffset_acct` (→ [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md)).

## Check constraints

| name | expression |
|---|---|
| `c_acctschema_gl.c_acctschema_gl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema_gl.c_acctschema_gl_usecurrencybalancing_check` | `usecurrencybalancing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema_gl.c_acctschema_gl_usesuspensebalancing_check` | `usesuspensebalancing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema_gl.c_acctschema_gl_usesuspenseerror_check` | `usesuspenseerror = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctschema_gl.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_acctschema_gl.commitmentoffset_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_GL : ""
  C_VALIDCOMBINATION ||--o{ C_ACCTSCHEMA_GL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

27 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_acctschema_gl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
