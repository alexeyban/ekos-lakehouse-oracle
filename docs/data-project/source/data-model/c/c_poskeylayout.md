---
title: "C_POSKEYLAYOUT"
order: 135
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.aef178
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_POSKEYLAYOUT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POSKeyLayout`, access level 2 - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_poskeylayout_id` | POS Key Layout | numeric(10,0) | PK | yes |  | POS Function Key Layout |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `c_poskeylayout_uu` | C_POSKeyLayout_UU | character varying(36) |  |  |  | C_POSKeyLayout_UU; default `NULL::character varying` |
| `columns` | Columns | numeric(10,0) |  |  |  | Number of columns; default `NULL::numeric` |
| `poskeylayouttype` | POS Key Layout Type | character(1) |  |  | `K` Keyboard, `N` Numberpad, `P` Product | The type of Key Layout; default `NULL::bpchar` |
| `ad_printcolor_id` | Print Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  | Color used for printing and display; default `NULL::numeric` |
| `ad_printfont_id` | Print Font | numeric(10,0) | → [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  | Maintain Print Font; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_poskeylayout.c_poskeylayout_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | c_poskeylayout.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) | c_poskeylayout.ad_printfont_id → ad_printfont.ad_printfont_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.c_poskeylayout_id → c_poskeylayout.c_poskeylayout_id | NO ACTION |
| [C_POSKEY](../../../source/data-model/c/c_poskey.md) | c_poskey.c_poskeylayout_id → c_poskeylayout.c_poskeylayout_id | CASCADE |

```mermaid
erDiagram
  AD_PRINTCOLOR ||--o{ C_POSKEYLAYOUT : ""
  AD_PRINTFONT ||--o{ C_POSKEYLAYOUT : ""
  C_POSKEYLAYOUT ||--o{ C_POS : ""
  C_POSKEYLAYOUT ||--o{ C_POSKEY : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `POSKEYLAYOUTTYPE` | `K` | Keyboard |
| `POSKEYLAYOUTTYPE` | `N` | Numberpad |
| `POSKEYLAYOUTTYPE` | `P` | Product |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_POSKEYLAYOUT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_poskeylayout.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
