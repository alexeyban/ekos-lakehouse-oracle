---
title: "AD_TABLE_ACCESS"
order: 184
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.69df6d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TABLE_ACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Table_Access`, access level 6 - System - Client.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_role_id` | Role | numeric(10,0) | PK → [AD_ROLE](../../../source/data-model/ad/ad_role.md) | yes |  | Responsibility Role |
| `ad_table_id` | Table | numeric(10,0) | PK → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `accesstyperule` | Access Type | character(1) | PK | yes | `A` Accessing, `E` Exporting, `R` Reporting | The type of access for this rule; default `'G'::bpchar` |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'N'::bpchar` |
| `iscanreport` |  | character(1) |  | yes |  | default `'Y'::bpchar` |
| `iscanexport` |  | character(1) |  | yes |  | default `'Y'::bpchar` |
| `isexclude` | Exclude | character(1) |  | yes | `Y` yes, `N` no | Exclude access to the data - if not selected Include access to the data; default `'Y'::bpchar` |
| `ad_table_access_uu` | AD_Table_Access_UU | character varying(36) |  |  |  | AD_Table_Access_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_table_access.ad_table_access_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table_access.ad_table_access_iscanexport_check` | `iscanexport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table_access.ad_table_access_iscanreport_check` | `iscanreport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table_access.ad_table_access_isexclude_check` | `isexclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table_access.ad_table_access_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_table_access.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_table_access.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_table_access.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_table_access.ad_table_id → ad_table.ad_table_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_TABLE_ACCESS : ""
  AD_ORG ||--o{ AD_TABLE_ACCESS : ""
  AD_ROLE ||--o{ AD_TABLE_ACCESS : ""
  AD_TABLE ||--o{ AD_TABLE_ACCESS : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCESSTYPERULE` | `A` | Accessing |
| `ACCESSTYPERULE` | `E` | Exporting |
| `ACCESSTYPERULE` | `R` | Reporting |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TABLE_ACCESS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_table_access.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
