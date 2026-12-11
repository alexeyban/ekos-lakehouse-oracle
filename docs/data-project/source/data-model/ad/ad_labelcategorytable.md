---
title: "AD_LABELCATEGORYTABLE"
order: 74
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.36fed2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_LABELCATEGORYTABLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_LabelCategoryTable`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_labelcategorytable_id` | numeric(10,0) | PK | yes | Label Category Table Access |  |  |  |
| `ad_labelcategorytable_uu` | character varying(36) |  |  | Label Category Table Access |  |  |  |
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `created` | timestamp without time zone |  |  | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `updated` | timestamp without time zone |  |  | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_labelcategory_id` | numeric(10,0) |  | yes | Label Category | [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_labelcategorytable.ad_labelcategorytable_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | ad_labelcategorytable.ad_labelcategory_id → ad_labelcategory.ad_labelcategory_id | NO ACTION |
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | ad_labelcategorytable.AD_LabelCategory_ID → ad_labelcategory.ad_labelcategory_id |  |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_labelcategorytable.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LABELCATEGORY ||--o{ AD_LABELCATEGORYTABLE : ""
  AD_TABLE ||--o{ AD_LABELCATEGORYTABLE : ""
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
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-05-13T11:18 | iD10 | `add_column` | IsActive | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_constraint` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_LabelCategory_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Created | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_LabelCategoryTable_UU | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_Table_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Updated | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `create_table` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Updated | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `create_table` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_constraint` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_Table_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_Org_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | CreatedBy | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | UpdatedBy | IDEMPIERE-5259 |

## Notes

<!-- ekos:manual id="table.ad_labelcategorytable.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
