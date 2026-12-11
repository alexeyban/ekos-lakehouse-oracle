---
title: "AD_VIEWCOMPONENT"
order: 233
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e32585
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_VIEWCOMPONENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ViewComponent`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_viewcomponent_id` | numeric(10,0) | PK | yes | Database View Component |  |  |  |
| `ad_viewcomponent_uu` | character varying(36) |  |  | AD_ViewComponent_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `fromclause` | character varying(4000) |  | yes | Sql FROM |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(50) |  | yes | Name |  |  |  |
| `otherclause` | character varying(2000) |  |  | Other SQL Clause |  |  |  |
| `referenced_table_id` | numeric(10,0) |  |  | Referenced Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `whereclause` | character varying(2000) |  |  | Sql WHERE |  |  |  |
| `isunionall` | character(1) |  | yes | Is UNION ALL |  |  |  |
| `isdistinct` | character(1) |  | yes | Distinct |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_viewcomponent.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
