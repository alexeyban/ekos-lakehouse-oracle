---
title: "AD_PACKAGE_EXP"
order: 95
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1e7492
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_EXP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Exp`, access level 6 - System - Client.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_package_exp_id` | Package Exp | numeric(10,0) | yes |  | Package Exp. |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `ad_package_type` | Package Type | character varying(1) |  | `L` Local Transfer, `R` Remote Transfer, `X` XML File | Package Type |
| `email` | EMail Address | character varying(30) |  |  | Electronic Mail Address; ⚠️ may hold personal data (email) |
| `instructions` | Instructions | character varying(1000) |  |  | Instructions |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `processed` | Processed | character(1) |  | `Y` yes, `N` no | The document has been processed |
| `releaseno` | Release No | character varying(20) |  | `Release 2.5.2a` Release 2.5.2a, `Release 2.5.2b` Release 2.5.2b, `Release 2.5.2c` Release 2.5.2c, [8 more](#codes) | Internal Release Number |
| `version` | Version | character varying(20) |  |  | Version of the table definition |
| `username` | User Name | character varying(30) |  |  | User Name |
| `processing` | Process Now | character(1) | yes | `Y` yes, `N` no | Process Now |
| `pk_version` | Package Version | character varying(20) | yes |  | Package Version |
| `file_directory` | File_Directory | character varying(255) |  |  | File_Directory |
| `description` | Description | character varying(1000) |  |  | Optional short description of the record |
| `ad_package_exp_uu` | AD_Package_Exp_UU | character varying(36) |  |  | AD_Package_Exp_UU; default `NULL::character varying` |
| `datefrom` | Date From | timestamp without time zone |  |  | Starting date for a range |
| `isexportdictionaryentity` | Export Dictionary Entity | character(1) | yes | `Y` yes, `N` no | Export Dictionary Entity; default `'N'::bpchar` |

key is given for 1 of 23 rows only: `ad_package_exp_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_package_exp.ad_package_exp_isexportdictionaryentity_check` | `isexportdictionaryentity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_package_exp_id → ad_package_exp.ad_package_exp_id | NO ACTION |

```mermaid
erDiagram
  AD_PACKAGE_EXP ||--o{ AD_PACKAGE_EXP_DETAIL : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AD_PACKAGE_TYPE` | `L` | Local Transfer |
| `AD_PACKAGE_TYPE` | `R` | Remote Transfer |
| `AD_PACKAGE_TYPE` | `X` | XML File |
| `RELEASENO` | `Release 2.5.2a` | Release 2.5.2a |
| `RELEASENO` | `Release 2.5.2b` | Release 2.5.2b |
| `RELEASENO` | `Release 2.5.2c` | Release 2.5.2c |
| `RELEASENO` | `Release 2.5.2d` | Release 2.5.2d |
| `RELEASENO` | `Release 2.5.2e` | Release 2.5.2e |
| `RELEASENO` | `Release 2.5.3a` | Release 2.5.3a |
| `RELEASENO` | `Release 2.5.3b` | Release 2.5.3b |
| `RELEASENO` | `Release 3.1.0` | Release 3.1.0 |
| `RELEASENO` | `Release 3.2.0` | Release 3.2.0 |
| `RELEASENO` | `Release 3.3.0` | Release 3.3.0 |
| `RELEASENO` | `all` | No specific release |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

43 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-10-27T15:12 | iD12 | `add_column` | IsIncludeOrganizationId | IDEMPIERE-6706 |
| 2025-10-27T15:12 | iD12 | `add_column` | IsIncludeOrganizationId | IDEMPIERE-6706 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_EXP_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PK_VERSION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_11_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_11_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PK_VERSION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | RELEASENO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.IsIncludeOrganizationId` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_exp.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
