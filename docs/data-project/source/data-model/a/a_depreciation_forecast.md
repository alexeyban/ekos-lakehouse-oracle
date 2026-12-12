---
title: "A_DEPRECIATION_FORECAST"
order: 32
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.41fb03
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_DEPRECIATION_FORECAST

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Forecast`, access level 7 - System - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_depreciation_forecast_id` | Depreciation Forecast | numeric(10,0) | PK | yes |  | Depreciation Forecast |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `a_end_asset_id` | To Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes |  | To Asset |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `datedoc` | Document Date | timestamp without time zone |  | yes |  | Date of the Document |
| `postingtype` | Posting Type | character(1) |  | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `a_start_asset_id` | From Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) (code) | yes |  | From Asset |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `a_depreciation_forecast_uu` | A_Depreciation_Forecast_UU | character varying(36) |  |  |  | A_Depreciation_Forecast_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_forecast.a_depreciation_forecast_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_forecast.a_depreciation_forecast_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_depreciation_forecast.a_end_asset_id → a_asset.a_asset_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_DEPRECIATION_FORECAST : ""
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

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_DEPRECIATION_FORECAST_UU | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_depreciation_forecast.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
