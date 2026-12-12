---
title: "A_ASSET_TYPE"
order: 25
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a88d81
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_TYPE

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Type`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `a_asset_type_id` | Asset Type | numeric(10,0) | yes |  | Asset Type |
| `name` | Name | character varying(120) | yes |  | Alphanumeric identifier of the entity |
| `value` | Search Key | character varying(40) | yes |  | Search key for the record in the format required - must be unique |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isowned` | Owned | character varying(2) | yes | `NX` No, `XN` - / Default No, `XX` -, [2 more](#codes) | The asset is owned by the organization; default `'XX'::character varying` |
| `isinposession` | In Possession | character varying(2) | yes | `NX` No, `XN` - / Default No, `XX` -, [2 more](#codes) | The asset is in the possession of the organization; default `'XX'::character varying` |
| `isdepreciable` | Is Depreciable | character varying(2) | yes | `NX` No, `XN` - / Default No, `XX` -, [2 more](#codes) | This asset CAN be depreciated; default `'XX'::character varying` |
| `a_asset_type_uu` | A_Asset_Type_UU | character varying(36) |  |  | A_Asset_Type_UU; default `NULL::character varying` |

key is given for 1 of 15 rows only: `a_asset_type_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `a_asset_type.a_asset_type_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.a_asset_type_id → a_asset_type.a_asset_type_id | NO ACTION |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | a_asset_group.a_asset_type_id → a_asset_type.a_asset_type_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.a_asset_type_id → a_asset_type.a_asset_type_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET_TYPE ||--o{ A_ASSET : ""
  A_ASSET_TYPE ||--o{ A_ASSET_GROUP : ""
  A_ASSET_TYPE ||--o{ I_FIXEDASSET : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISDEPRECIABLE` | `NX` | No |
| `ISDEPRECIABLE` | `XN` | - / Default No |
| `ISDEPRECIABLE` | `XX` | - |
| `ISDEPRECIABLE` | `XY` | - / Default Yes |
| `ISDEPRECIABLE` | `YX` | Yes |
| `ISINPOSESSION` | `NX` | No |
| `ISINPOSESSION` | `XN` | - / Default No |
| `ISINPOSESSION` | `XX` | - |
| `ISINPOSESSION` | `XY` | - / Default Yes |
| `ISINPOSESSION` | `YX` | Yes |
| `ISOWNED` | `NX` | No |
| `ISOWNED` | `XN` | - / Default No |
| `ISOWNED` | `XX` | - |
| `ISOWNED` | `XY` | - / Default Yes |
| `ISOWNED` | `YX` | Yes |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

41 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISOWNED | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISDEPRECIABLE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISOWNED | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISDEPRECIABLE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_type.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
