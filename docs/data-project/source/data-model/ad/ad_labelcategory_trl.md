---
title: "AD_LABELCATEGORY_TRL"
order: 75
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.519d88
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_LABELCATEGORY_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  |
| `ad_labelcategory_id` | numeric(10,0) | PK → [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | yes |  |
| `ad_labelcategory_trl_uu` | character varying(36) |  |  | default `NULL::character varying` |
| `ad_language` | character varying(6) | PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | yes |  |
| `ad_org_id` | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  |
| `created` | timestamp without time zone |  | yes |  |
| `createdby` | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  |
| `description` | character varying(255) |  |  | default `NULL::character varying` |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `istranslated` | character(1) |  | yes | default `'N'::bpchar` |
| `name` | character varying(60) |  | yes |  |
| `updated` | timestamp without time zone |  | yes |  |
| `updatedby` | numeric(10,0) |  | yes |  |

## Check constraints

| name | expression |
|---|---|
| `ad_labelcategory_trl.ad_labelcategory_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_labelcategory_trl.ad_labelcategory_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_labelcategory_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | ad_labelcategory_trl.AD_LabelCategory_ID → ad_labelcategory.ad_labelcategory_id |  |
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | ad_labelcategory_trl.ad_labelcategory_id → ad_labelcategory.ad_labelcategory_id | CASCADE |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_labelcategory_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_labelcategory_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_labelcategory_trl.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_LABELCATEGORY ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_LANGUAGE ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_ORG ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_USER ||--o{ AD_LABELCATEGORY_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

16 change(s); the latest:

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5259 (all 15 rows).

| applied | operation |
|---|---|
| 2022-05-13T11:18 | `create_table` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `create_table` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |
| 2022-05-13T11:18 | `add_constraint` |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_labelcategory_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
