---
title: "PA_COLORSCHEMA"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.81159a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_COLORSCHEMA

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ColorSchema`, access level 6 - System - Client.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `pa_colorschema_id` | Color Schema | numeric(10,0) | PK | yes | Performance Color Schema |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `mark1percent` | Mark 1 Percent | numeric(10,0) |  | yes | Percentage up to this color is used; default `0` |
| `ad_printcolor1_id` | Color 1 | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | yes | First color used |
| `mark2percent` | Mark 2 Percent | numeric(10,0) |  | yes | Percentage up to this color is used; default `0` |
| `ad_printcolor2_id` | Color 2 | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) | yes | Second color used |
| `mark3percent` | Mark 3 Percent | numeric(10,0) |  |  | Percentage up to this color is used; default `0` |
| `ad_printcolor3_id` | Color 3 | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  | Third color used |
| `mark4percent` | Mark 4 Percent | numeric(10,0) |  |  | Percentage up to this color is used; default `0` |
| `ad_printcolor4_id` | Color 4 | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  | Forth color used |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization |
| `pa_colorschema_uu` | PA_ColorSchema_UU | character varying(36) |  |  | PA_ColorSchema_UU; default `NULL::character varying` |

values is given for 1 of 20 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `pa_colorschema.pa_colorschema_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pa_colorschema.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | pa_colorschema.ad_printcolor1_id → ad_printcolor.ad_printcolor_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goal.pa_colorschema_id → pa_colorschema.pa_colorschema_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ PA_COLORSCHEMA : ""
  AD_PRINTCOLOR ||--o{ PA_COLORSCHEMA : ""
  PA_COLORSCHEMA ||--o{ PA_GOAL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_colorschema.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
