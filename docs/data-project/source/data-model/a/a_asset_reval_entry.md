---
title: "A_ASSET_REVAL_ENTRY"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7a650d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_REVAL_ENTRY

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Reval_Entry`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_reval_entry_id` | numeric(10,0) | PK | yes | Asset Reval. Entry |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `a_effective_date` | timestamp without time zone |  | yes | Effective Date |  |  |  |
| `a_reval_cal_method` | character varying(3) |  | yes | A_Reval_Cal_Method |  |  |  |
| `a_reval_multiplier` | character varying(3) |  | yes | Reval. Multiplier |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `c_period_id` | numeric(10,0) |  |  | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datedoc` | timestamp without time zone |  |  | Document Date |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `gl_category_id` | numeric(10,0) |  |  | GL Category | [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  |  |
| `documentno` | character varying(60) |  | yes | Document No |  |  |  |
| `description` | character varying(510) |  | yes | Description |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  |  | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `a_reval_effective_date` | character varying(2) |  | yes | Reval. Effective Date |  |  |  |
| `a_rev_code` | character varying(3) |  | yes | Rev. Code |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_asset_reval_entry_uu` | character varying(36) |  |  | A_Asset_Reval_Entry_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_reval_entry.a_asset_reval_entry_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_reval_entry.a_asset_reval_entry_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_asset_reval_entry.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | a_asset_reval_entry.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | a_asset_reval_entry.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_asset_reval_entry.c_period_id → c_period.c_period_id | NO ACTION |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | a_asset_reval_entry.gl_category_id → gl_category.gl_category_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ A_ASSET_REVAL_ENTRY : ""
  C_CURRENCY ||--o{ A_ASSET_REVAL_ENTRY : ""
  C_DOCTYPE ||--o{ A_ASSET_REVAL_ENTRY : ""
  C_PERIOD ||--o{ A_ASSET_REVAL_ENTRY : ""
  GL_CATEGORY ||--o{ A_ASSET_REVAL_ENTRY : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

53 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.a_asset_reval_entry.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
