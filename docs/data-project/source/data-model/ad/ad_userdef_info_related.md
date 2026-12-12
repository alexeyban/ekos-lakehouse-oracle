---
title: "AD_USERDEF_INFO_RELATED"
order: 217
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a0aaa2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_INFO_RELATED

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Info_Related`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_userdef_info_related_id` | User defined Info Related | numeric(10,0) | PK | yes | User defined Info Related |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_userdef_info_id` | User defined Info Window | numeric(10,0) | → [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | yes | User defined Info Window |
| `ad_inforelated_id` | Info Related | numeric(10,0) | → [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | yes | Info Related |
| `name` | Name | character varying(60) |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |
| `ad_userdef_info_related_uu` | AD_UserDef_Info_Related_UU | character varying(36) |  |  | AD_UserDef_Info_Related_UU; default `NULL::character varying` |
| `displaylogic` | Display Logic | character varying(2000) |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  |  | Method of ordering records; lowest number comes first |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_info_related.ad_userdef_info_related_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | ad_userdef_info_related.ad_inforelated_id → ad_inforelated.ad_inforelated_id | NO ACTION |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info_related.ad_userdef_info_id → ad_userdef_info.ad_userdef_info_id | NO ACTION |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info_related.AD_UserDef_Info_ID → ad_userdef_info.ad_userdef_info_id |  |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_INFORELATED ||--o{ AD_USERDEF_INFO_RELATED : ""
  AD_USERDEF_INFO ||--o{ AD_USERDEF_INFO_RELATED : ""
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

## Schema history

42 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-4459 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-09-29T07:30 | `add_column` | AD_UserDef_Info_Related_UU |
| 2020-09-29T07:30 | `modify_column` | SeqNo |
| 2020-09-29T07:30 | `add_column` | CreatedBy |
| 2020-09-29T07:30 | `add_column` | Created |
| 2020-09-29T07:30 | `create_table` |  |
| 2020-09-29T07:30 | `add_column` | UpdatedBy |
| 2020-09-29T07:30 | `add_column` | Updated |
| 2020-09-29T07:30 | `modify_column` | SeqNo |
| 2020-09-29T07:30 | `add_constraint` |  |
| 2020-09-29T07:30 | `add_column` | IsActive |
| 2020-09-29T07:30 | `add_column` | Name |
| 2020-09-29T07:30 | `add_column` | Created |
| 2020-09-29T07:30 | `add_constraint` |  |
| 2020-09-29T07:30 | `modify_column` | SeqNo |
| 2020-09-29T07:30 | `add_column` | IsActive |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_info_related.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
