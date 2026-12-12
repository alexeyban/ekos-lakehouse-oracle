---
title: "A_ASSET_REVAL_ENTRY"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.970a1e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_REVAL_ENTRY

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Reval_Entry`, access level 7 - System - Client - Org.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_reval_entry_id` | Asset Reval. Entry | numeric(10,0) | PK | yes |  | Asset Reval. Entry |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `a_effective_date` | Effective Date | timestamp without time zone |  | yes |  | Effective Date |
| `a_reval_cal_method` | A_Reval_Cal_Method | character varying(3) |  | yes | `DFT` Default, `IDF` Inception to date, `YBF` Year Balances | A_Reval_Cal_Method |
| `a_reval_multiplier` | Reval. Multiplier | character varying(3) |  | yes | `FAC` Factor, `IND` Index | Reval. Multiplier |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  | Period of the Calendar |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `datedoc` | Document Date | timestamp without time zone |  |  |  | Date of the Document |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `processing` | Process Now | character(1) |  | yes | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `postingtype` | Posting Type | character(1) |  | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `gl_category_id` | GL Category | numeric(10,0) | → [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  |  | General Ledger Category |
| `documentno` | Document No | character varying(60) |  | yes |  | Document sequence number of the document |
| `description` | Description | character varying(510) |  | yes |  | Optional short description of the record |
| `dateacct` | Account Date | timestamp without time zone |  |  |  | Accounting Date |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type or rules |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  | Rules for accounting |
| `a_reval_effective_date` | Reval. Effective Date | character varying(2) |  | yes | `DA` Date Acquired, `RD` Revaluation Date, `SD` Date Depreciation Started | Reval. Effective Date |
| `a_rev_code` | Rev. Code | character varying(3) |  | yes | `R01` Revaluation Code #1, `R02` Revaluation Code #2, `R03` Revaluation Code #3 | Rev. Code |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `a_asset_reval_entry_uu` | A_Asset_Reval_Entry_UU | character varying(36) |  |  |  | A_Asset_Reval_Entry_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_REV_CODE` | `R01` | Revaluation Code #1 |
| `A_REV_CODE` | `R02` | Revaluation Code #2 |
| `A_REV_CODE` | `R03` | Revaluation Code #3 |
| `A_REVAL_CAL_METHOD` | `DFT` | Default |
| `A_REVAL_CAL_METHOD` | `IDF` | Inception to date |
| `A_REVAL_CAL_METHOD` | `YBF` | Year Balances |
| `A_REVAL_EFFECTIVE_DATE` | `DA` | Date Acquired |
| `A_REVAL_EFFECTIVE_DATE` | `RD` | Revaluation Date |
| `A_REVAL_EFFECTIVE_DATE` | `SD` | Date Depreciation Started |
| `A_REVAL_MULTIPLIER` | `FAC` | Factor |
| `A_REVAL_MULTIPLIER` | `IND` | Index |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_reval_entry.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
