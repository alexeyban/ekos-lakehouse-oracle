---
title: "AD_LABEL"
order: 71
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ad19fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_LABEL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Label`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_label_id` | Label | numeric(10,0) | PK | yes | Record Label; default `NULL::numeric` |
| `ad_label_uu` | Label | character varying(36) |  |  | Record Label; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  |  | Organizational entity within tenant; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  | User who created this records; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone |  |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  | User who updated this records; default `NULL::numeric` |
| `isactive` | Active | character(1) |  |  | The record is active in the system; default `'Y'::bpchar` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `ad_labelcategory_id` | Label Category | numeric(10,0) | → [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) |  | Category of a Label; default `NULL::numeric` |
| `ad_labelstyle_id` | Label Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  | Label CSS Style; default `NULL::numeric` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_label.ad_label_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | ad_label.AD_LabelCategory_ID → ad_labelcategory.ad_labelcategory_id |  |
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | ad_label.ad_labelcategory_id → ad_labelcategory.ad_labelcategory_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_label.ad_labelstyle_id → ad_style.ad_style_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_LABELASSIGNMENT](../../../source/data-model/ad/ad_labelassignment.md) | ad_labelassignment.AD_Label_ID → ad_label.ad_label_id |  |
| [AD_LABELASSIGNMENT](../../../source/data-model/ad/ad_labelassignment.md) | ad_labelassignment.ad_label_id → ad_label.ad_label_id | NO ACTION |
| [AD_LABEL_TRL](../../../source/data-model/ad/ad_label_trl.md) | ad_label_trl.ad_label_id → ad_label.ad_label_id | CASCADE |
| [AD_LABEL_TRL](../../../source/data-model/ad/ad_label_trl.md) | ad_label_trl.AD_Label_ID → ad_label.ad_label_id |  |

```mermaid
erDiagram
  AD_LABEL ||--o{ AD_LABELASSIGNMENT : ""
  AD_LABEL ||--o{ AD_LABEL_TRL : ""
  AD_LABELCATEGORY ||--o{ AD_LABEL : ""
  AD_STYLE ||--o{ AD_LABEL : ""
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
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

32 change(s); the latest:

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5259 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2022-05-13T11:18 | `create_table` |  |
| 2022-05-13T11:18 | `add_column` | UpdatedBy |
| 2022-05-13T11:18 | `add_column` | Description |
| 2022-05-13T11:18 | `add_column` | CreatedBy |
| 2022-05-13T11:18 | `add_column` | Name |
| 2022-05-13T11:18 | `add_column` | Description |
| 2022-05-13T11:18 | `add_column` | Created |
| 2022-05-13T11:18 | `add_column` | AD_Client_ID |
| 2022-05-13T11:18 | `add_constraint` |  |
| 2022-05-13T11:18 | `add_column` | AD_Label_UU |
| 2022-05-13T11:18 | `add_column` | IsActive |
| 2022-05-13T11:18 | `add_constraint` |  |
| 2022-05-13T11:18 | `add_column` | Name |
| 2022-05-13T11:18 | `add_column` | AD_Org_ID |
| 2022-05-13T11:18 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_label.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
