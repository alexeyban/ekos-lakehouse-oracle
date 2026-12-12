---
title: "C_POSKEY"
order: 134
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a3b8b4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_POSKEY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POSKey`, access level 2 - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_poskey_id` | POS Key | numeric(10,0) | PK | yes | POS Function Key |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `c_poskeylayout_id` | POS Key Layout | numeric(10,0) | → [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) | yes | POS Function Key Layout |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first; default `0` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `qty` | Quantity | numeric |  |  | Quantity |
| `ad_printcolor_id` | Print Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  | Color used for printing and display |
| `c_poskey_uu` | C_POSKey_UU | character varying(36) |  |  | C_POSKey_UU; default `NULL::character varying` |
| `subkeylayout_id` | Key Layout | numeric(10,0) | → [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) (code) |  | Key Layout to be displayed when this key is pressed; default `NULL::numeric` |
| `text` | Description | character varying(22) |  |  | Description; default `NULL::character varying` |
| `spanx` | Column span | numeric(10,0) |  |  | Number of columns spanned; default `NULL::numeric` |
| `spany` | Row Span | numeric(10,0) |  |  | Number of rows spanned; default `NULL::numeric` |
| `ad_image_id` | Image | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  | Image or Icon; default `NULL::numeric` |
| `ad_printfont_id` | Print Font | numeric(10,0) | → [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  | Maintain Print Font; default `NULL::numeric` |

values is given for 1 of 22 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_poskey.c_poskey_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | c_poskey.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | c_poskey.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) | c_poskey.ad_printfont_id → ad_printfont.ad_printfont_id | NO ACTION |
| [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) | c_poskey.c_poskeylayout_id → c_poskeylayout.c_poskeylayout_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_poskey.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_IMAGE ||--o{ C_POSKEY : ""
  AD_PRINTCOLOR ||--o{ C_POSKEY : ""
  AD_PRINTFONT ||--o{ C_POSKEY : ""
  C_POSKEYLAYOUT ||--o{ C_POSKEY : ""
  M_PRODUCT ||--o{ C_POSKEY : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

28 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (tmp_col_4_tmp).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_poskey.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
