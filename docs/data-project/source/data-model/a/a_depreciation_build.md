---
title: "A_DEPRECIATION_BUILD"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.000674
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_DEPRECIATION_BUILD

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Build`, access level 7 - System - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_depreciation_build_id` | Build Depreciation | numeric(10,0) | PK | yes |  | Build Depreciation |
| `ad_client_id` | Tenant | numeric(10,0) |  |  |  | Tenant for this installation. |
| `a_end_asset_id` | To Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | To Asset |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  | Period of the Calendar |
| `createdby` | Created By | numeric(10,0) |  |  |  | User who created this records |
| `datedoc` | Document Date | timestamp without time zone |  |  |  | Date of the Document |
| `periodno` | Period No | numeric(10,0) |  |  |  | Unique Period Number |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  |  | User who updated this records |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `postingtype` | Posting Type | character(1) |  |  | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction; default `'A'::bpchar` |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system |
| `dateacct` | Account Date | timestamp without time zone |  |  |  | Accounting Date |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `a_start_asset_id` | From Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) (code) |  |  | From Asset |
| `ad_org_id` | Organization | numeric(10,0) |  |  |  | Organizational entity within tenant |
| `a_depreciation_build_uu` | A_Depreciation_Build_UU | character varying(36) |  |  |  | A_Depreciation_Build_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_build.a_depreciation_build_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_build.a_depreciation_build_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_depreciation_build.a_end_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_depreciation_build.c_period_id → c_period.c_period_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_DEPRECIATION_BUILD : ""
  C_PERIOD ||--o{ A_DEPRECIATION_BUILD : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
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

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_DEPRECIATION_BUILD_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_depreciation_build.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
