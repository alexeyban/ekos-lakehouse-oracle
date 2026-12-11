---
title: "AD_STYLE"
order: 173
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.00cf12
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_STYLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Style`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_style_id` | numeric(10,0) | PK | yes | Style |  |  |  |
| `ad_style_uu` | character varying(36) |  | yes | Style |  |  |  |
| `created` | timestamp without time zone |  |  | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `iswrapwithspan` | character(1) |  | yes | Wrap With Span |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_style.ad_style_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_style.ad_style_iswrapwithspan_check` | `iswrapwithspan = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_style.entitytype → ad_entitytype.entitytype | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_infocolumn.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_LABEL](../../../source/data-model/ad/ad_label.md) | ad_label.ad_labelstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | ad_labelcategory.ad_labelstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | ad_printformatitem.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_SEARCHDEFINITION](../../../source/data-model/ad/ad_searchdefinition.md) | ad_searchdefinition.ad_style_id → ad_style.ad_style_id | NO ACTION |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | ad_statusline.ad_style_id → ad_style.ad_style_id | NO ACTION |
| [AD_STYLELINE](../../../source/data-model/ad/ad_styleline.md) | ad_styleline.ad_style_id → ad_style.ad_style_id | NO ACTION |
| [AD_STYLELINE](../../../source/data-model/ad/ad_styleline.md) | ad_styleline.AD_Style_ID → ad_style.ad_style_id |  |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) | ad_userdef_info_column.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_STYLE : ""
  AD_STYLE ||--o{ AD_FIELD : ""
  AD_STYLE ||--o{ AD_INFOCOLUMN : ""
  AD_STYLE ||--o{ AD_LABEL : ""
  AD_STYLE ||--o{ AD_LABELCATEGORY : ""
  AD_STYLE ||--o{ AD_PRINTFORMATITEM : ""
  AD_STYLE ||--o{ AD_SEARCHDEFINITION : ""
  AD_STYLE ||--o{ AD_STATUSLINE : ""
  AD_STYLE ||--o{ AD_STYLELINE : ""
  AD_STYLE ||--o{ AD_USERDEF_FIELD : ""
  AD_STYLE ||--o{ AD_USERDEF_INFO_COLUMN : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-11T13:43 | iD11 | `add_column` | IsWrapWithSpan | IDEMPIERE-5482 |
| 2023-04-11T13:43 | iD11 | `add_column` | IsWrapWithSpan | IDEMPIERE-5482 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_STYLE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2019-12-27T17:15 | i7.1 | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-12-27T17:15 | i7.1 | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-21T12:40 | i6.2z | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-21T12:40 | i6.2z | `modify_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-15T11:44 | i6.2z | `add_constraint` |  | IDEMPIERE-3952 |
| 2019-04-15T11:44 | i6.2z | `add_constraint` |  | IDEMPIERE-3952 |
| 2019-04-15T11:44 | i6.2z | `add_column` | EntityType | IDEMPIERE-3952 |
| 2019-04-15T11:44 | i6.2z | `add_column` | EntityType | IDEMPIERE-3952 |
| 2016-05-06T18:00 | i3.1 | `create_table` |  |  |

## Notes

<!-- ekos:manual id="table.ad_style.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
