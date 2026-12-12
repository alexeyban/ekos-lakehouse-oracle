---
title: "AD_LABELCATEGORYTABLE"
order: 74
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2fac4f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_LABELCATEGORYTABLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_LabelCategoryTable`, access level 6 - System - Client.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_labelcategorytable_id` | Label Category Table Access | numeric(10,0) | PK | yes | Label Category Table Access; default `NULL::numeric` |
| `ad_labelcategorytable_uu` | Label Category Table Access | character varying(36) |  |  | Label Category Table Access; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  |  | Organizational entity within tenant; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  | User who created this records; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone |  |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  | User who updated this records; default `NULL::numeric` |
| `isactive` | Active | character(1) |  |  | The record is active in the system; default `'Y'::bpchar` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `ad_labelcategory_id` | Label Category | numeric(10,0) | → [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | yes | Category of a Label |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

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

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5259 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2022-05-13T11:18 | `add_column` | IsActive |
| 2022-05-13T11:18 | `add_constraint` |  |
| 2022-05-13T11:18 | `add_column` | AD_LabelCategory_ID |
| 2022-05-13T11:18 | `add_column` | Created |
| 2022-05-13T11:18 | `add_column` | AD_LabelCategoryTable_UU |
| 2022-05-13T11:18 | `add_column` | AD_Table_ID |
| 2022-05-13T11:18 | `add_column` | Updated |
| 2022-05-13T11:18 | `create_table` |  |
| 2022-05-13T11:18 | `add_column` | Updated |
| 2022-05-13T11:18 | `create_table` |  |
| 2022-05-13T11:18 | `add_constraint` |  |
| 2022-05-13T11:18 | `add_column` | AD_Table_ID |
| 2022-05-13T11:18 | `add_column` | AD_Org_ID |
| 2022-05-13T11:18 | `add_column` | CreatedBy |
| 2022-05-13T11:18 | `add_column` | UpdatedBy |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_labelcategorytable.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
