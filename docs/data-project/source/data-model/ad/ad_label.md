---
title: "AD_LABEL"
order: 71
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b80977
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_LABEL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Label`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_label_id` | numeric(10,0) | PK | yes | Label |  |  |  |
| `ad_label_uu` | character varying(36) |  |  | Label |  |  |  |
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `created` | timestamp without time zone |  |  | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `updated` | timestamp without time zone |  |  | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `ad_labelcategory_id` | numeric(10,0) |  |  | Label Category | [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) |  |  |
| `ad_labelstyle_id` | numeric(10,0) |  |  | Label Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-05-13T11:18 | iD10 | `create_table` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | UpdatedBy | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Description | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | CreatedBy | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Name | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Description | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Created | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_Client_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_constraint` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_Label_UU | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | IsActive | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_constraint` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Name | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_Org_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_constraint` |  | IDEMPIERE-5259 |

## Notes

<!-- ekos:manual id="table.ad_label.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
