---
title: "AD_PACKAGE_UUID_MAP"
order: 103
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.fc3780
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_UUID_MAP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_UUID_Map`, access level 2 - Client.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

required: yes (all 12 rows).

| column | business name | type | key | notes |
|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | Organizational entity within tenant |
| `ad_package_uuid_map_id` | UUID Mapping | numeric(10,0) | PK | UUID Mapping between tenant |
| `ad_package_uuid_map_uu` | AD_Package_UUID_Map_UU | character varying(36) |  | AD_Package_UUID_Map_UU |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | Database Table information |
| `created` | Created | timestamp without time zone |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | User who created this records |
| `isactive` | Active | character(1) |  | The record is active in the system; default `'Y'::bpchar` |
| `source_uuid` | Source UUID | character varying(36) |  | UUID from the source tenant |
| `target_uuid` | Target UUID | character varying(36) |  | New UUID created by the pack in tenant |
| `updated` | Updated | timestamp without time zone |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | User who updated this records |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_package_uuid_map.ad_package_uuid_map_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_package_uuid_map.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TABLE ||--o{ AD_PACKAGE_UUID_MAP : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | update |  |  |

## Schema history

31 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | SOURCE_UUID |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `modify_column` | SOURCE_UUID |
| 2020-08-04T01:00 | `modify_column` | AD_PACKAGE_UUID_MAP_UU |
| 2020-08-04T01:00 | `add_constraint` |  |
| 2020-08-04T01:00 | `drop_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | AD_PACKAGE_UUID_MAP_UU |
| 2020-08-04T01:00 | `modify_column` | TARGET_UUID |
| 2020-08-04T01:00 | `modify_column` | AD_PACKAGE_UUID_MAP_UU |
| 2020-08-04T01:00 | `add_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `modify_column` | TARGET_UUID |
| 2020-08-04T01:00 | `drop_constraint` |  |
| 2020-08-04T01:00 | `modify_column` | SOURCE_UUID |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_uuid_map.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
