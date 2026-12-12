---
title: "AD_VIEWCOMPONENT"
order: 233
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.fc0764
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_VIEWCOMPONENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ViewComponent`, access level 4 - System.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_viewcomponent_id` | Database View Component | numeric(10,0) | PK | yes |  | Database View Component |
| `ad_viewcomponent_uu` | AD_ViewComponent_UU | character varying(36) |  |  |  | AD_ViewComponent_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `fromclause` | Sql FROM | character varying(4000) |  | yes |  | SQL FROM clause; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `name` | Name | character varying(50) |  | yes |  | Alphanumeric identifier of the entity |
| `otherclause` | Other SQL Clause | character varying(2000) |  |  |  | Other SQL Clause; default `NULL::character varying` |
| `referenced_table_id` | Referenced Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) (code) |  |  | Referenced Table; default `NULL::numeric` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `whereclause` | Sql WHERE | character varying(2000) |  |  |  | Fully qualified SQL WHERE clause; default `NULL::character varying` |
| `isunionall` | Is UNION ALL | character(1) |  | yes | `Y` yes, `N` no | The component view is UNION ALL; default `'N'::bpchar` |
| `isdistinct` | Distinct | character(1) |  | yes | `Y` yes, `N` no | Select Distinct; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_viewcomponent.ad_viewcomponent_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_viewcomponent.ad_viewcomponent_isdistinct_check` | `isdistinct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_viewcomponent.ad_viewcomponent_isunionall_check` | `isunionall = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_viewcomponent.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_viewcomponent.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_VIEWCOLUMN](../../../source/data-model/ad/ad_viewcolumn.md) | ad_viewcolumn.ad_viewcomponent_id → ad_viewcomponent.ad_viewcomponent_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_VIEWCOMPONENT : ""
  AD_TABLE ||--o{ AD_VIEWCOMPONENT : ""
  AD_VIEWCOMPONENT ||--o{ AD_VIEWCOLUMN : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

56 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-09-29T07:13 | iD10 | `add_column` | IsDistinct | IDEMPIERE-5434 |
| 2022-09-29T07:13 | iD10 | `add_column` | IsDistinct | IDEMPIERE-5434 |
| 2022-03-30T15:14 | iD10 | `modify_column` | FromClause | IDEMPIERE-5243 |
| 2022-03-30T15:14 | iD10 | `modify_column` | FromClause | IDEMPIERE-5243 |
| 2021-11-28T13:38 | i8.2z | `add_column` | IsUnionAll | IDEMPIERE-5060 |
| 2021-11-28T13:38 | i8.2z | `add_column` | IsUnionAll | IDEMPIERE-5060 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FROMCLAUSE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_viewcomponent.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
