---
title: "AD_LABELCATEGORY"
order: 73
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.44a7ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_LABELCATEGORY

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_LabelCategory`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_labelcategory_id` | Label Category | numeric(10,0) | PK | yes |  | Category of a Label; default `NULL::numeric` |
| `ad_labelcategory_uu` | Label Category | character varying(36) |  |  |  | Category of a Label; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  |  |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  |  |  | Organizational entity within tenant; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  |  |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  |  | User who created this records; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone |  |  |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  |  | User who updated this records; default `NULL::numeric` |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_labelstyle_id` | Label Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  | Label CSS Style; default `NULL::numeric` |
| `iscanbeusedinalltables` | Can Be Used in All Tables | character(1) |  |  | `Y` yes, `N` no | Can Be Used in All Tables; default `'Y'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_labelcategory.ad_labelcategory_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_labelcategory.ad_labelcategory_iscanbeusedinalltables_check` | `iscanbeusedinalltables = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_labelcategory.ad_labelstyle_id → ad_style.ad_style_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_LABEL](../../../source/data-model/ad/ad_label.md) | ad_label.AD_LabelCategory_ID → ad_labelcategory.ad_labelcategory_id |  |
| [AD_LABEL](../../../source/data-model/ad/ad_label.md) | ad_label.ad_labelcategory_id → ad_labelcategory.ad_labelcategory_id | NO ACTION |
| [AD_LABELCATEGORYTABLE](../../../source/data-model/ad/ad_labelcategorytable.md) | ad_labelcategorytable.ad_labelcategory_id → ad_labelcategory.ad_labelcategory_id | NO ACTION |
| [AD_LABELCATEGORYTABLE](../../../source/data-model/ad/ad_labelcategorytable.md) | ad_labelcategorytable.AD_LabelCategory_ID → ad_labelcategory.ad_labelcategory_id |  |
| [AD_LABELCATEGORY_TRL](../../../source/data-model/ad/ad_labelcategory_trl.md) | ad_labelcategory_trl.AD_LabelCategory_ID → ad_labelcategory.ad_labelcategory_id |  |
| [AD_LABELCATEGORY_TRL](../../../source/data-model/ad/ad_labelcategory_trl.md) | ad_labelcategory_trl.ad_labelcategory_id → ad_labelcategory.ad_labelcategory_id | CASCADE |

```mermaid
erDiagram
  AD_LABELCATEGORY ||--o{ AD_LABEL : ""
  AD_LABELCATEGORY ||--o{ AD_LABELCATEGORYTABLE : ""
  AD_LABELCATEGORY ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_STYLE ||--o{ AD_LABELCATEGORY : ""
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

30 change(s); the latest:

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5259 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2022-05-13T11:18 | `add_column` | AD_LabelStyle_ID |
| 2022-05-13T11:18 | `add_column` | IsCanBeUsedInAllTables |
| 2022-05-13T11:18 | `add_constraint` |  |
| 2022-05-13T11:18 | `add_column` | Description |
| 2022-05-13T11:18 | `add_column` | UpdatedBy |
| 2022-05-13T11:18 | `add_column` | Updated |
| 2022-05-13T11:18 | `add_column` | Description |
| 2022-05-13T11:18 | `add_column` | AD_LabelCategory_UU |
| 2022-05-13T11:18 | `add_column` | UpdatedBy |
| 2022-05-13T11:18 | `add_column` | IsActive |
| 2022-05-13T11:18 | `add_column` | AD_Client_ID |
| 2022-05-13T11:18 | `add_column` | IsCanBeUsedInAllTables |
| 2022-05-13T11:18 | `create_table` |  |
| 2022-05-13T11:18 | `add_column` | Created |
| 2022-05-13T11:18 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_labelcategory.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
