---
title: "C_ACCTSCHEMA_GL"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a7d716
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ACCTSCHEMA_GL

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema_GL`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_acctschema_id` | numeric(10,0) | PK | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `usesuspensebalancing` | character(1) |  | yes | Use Suspense Balancing |  |  |  |
| `suspensebalancing_acct` | numeric(10,0) |  |  | Suspense Balancing Acct |  |  |  |
| `usesuspenseerror` | character(1) |  | yes | Use Suspense Error |  |  |  |
| `suspenseerror_acct` | numeric(10,0) |  |  |  |  |  |  |
| `usecurrencybalancing` | character(1) |  | yes | Use Currency Balancing |  |  |  |
| `currencybalancing_acct` | numeric(10,0) |  |  | Currency Balancing Acct |  |  |  |
| `retainedearning_acct` | numeric(10,0) |  |  |  |  |  |  |
| `incomesummary_acct` | numeric(10,0) |  |  |  |  |  |  |
| `intercompanydueto_acct` | numeric(10,0) |  | yes | Intercompany Due To Acct |  |  |  |
| `intercompanyduefrom_acct` | numeric(10,0) |  | yes | Intercompany Due From Acct |  |  |  |
| `ppvoffset_acct` | numeric(10,0) |  | yes | PPV Offset |  |  |  |
| `commitmentoffset_acct` | numeric(10,0) |  | yes | Commitment Offset |  |  |  |
| `commitmentoffsetsales_acct` | numeric(10,0) |  | yes | Commitment Offset Sales |  |  |  |
| `c_acctschema_gl_uu` | character varying(36) |  |  | C_AcctSchema_GL_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_acctschema_gl.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
