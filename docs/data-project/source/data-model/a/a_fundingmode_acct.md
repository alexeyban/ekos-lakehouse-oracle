---
title: "A_FUNDINGMODE_ACCT"
order: 38
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3daa4d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_FUNDINGMODE_ACCT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_FundingMode_Acct`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `a_fundingmode_id` | numeric(10,0) |  | yes | Asset Funding Mode | [A_FUNDINGMODE](../../../source/data-model/a/a_fundingmode.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `a_fundingmode_acct` | numeric(10,0) |  | yes | Funding Mode Account |  |  |  |
| `a_fundingmode_acct_uu` | character varying(36) |  |  | A_FundingMode_Acct_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_fundingmode_acct.a_fundingmode_acct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_FUNDINGMODE](../../../source/data-model/a/a_fundingmode.md) | a_fundingmode_acct.a_fundingmode_id → a_fundingmode.a_fundingmode_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_fundingmode_acct.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | a_fundingmode_acct.a_fundingmode_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_FUNDINGMODE ||--o{ A_FUNDINGMODE_ACCT : ""
  C_ACCTSCHEMA ||--o{ A_FUNDINGMODE_ACCT : ""
  C_VALIDCOMBINATION ||--o{ A_FUNDINGMODE_ACCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_FUNDINGMODE_ACCT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-06-13T17:16 | i7.1z | `add_constraint` |  | IDEMPIERE-4334 |
| 2020-06-13T17:16 | i7.1z | `add_constraint` |  | IDEMPIERE-4334 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

## Notes

<!-- ekos:manual id="table.a_fundingmode_acct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
