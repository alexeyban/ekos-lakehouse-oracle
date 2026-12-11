---
title: "C_POSKEY"
order: 134
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e1ac8d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_POSKEY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POSKey`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_poskey_id` | numeric(10,0) | PK | yes | POS Key |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_poskeylayout_id` | numeric(10,0) |  | yes | POS Key Layout | [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `ad_printcolor_id` | numeric(10,0) |  |  | Print Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `c_poskey_uu` | character varying(36) |  |  | C_POSKey_UU |  |  |  |
| `subkeylayout_id` | numeric(10,0) |  |  | Key Layout | [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) |  |  |
| `text` | character varying(22) |  |  | Description |  |  |  |
| `spanx` | numeric(10,0) |  |  | Column span |  |  |  |
| `spany` | numeric(10,0) |  |  | Row Span |  |  |  |
| `ad_image_id` | numeric(10,0) |  |  | Image |  |  |  |
| `ad_printfont_id` | numeric(10,0) |  |  | Print Font | [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_poskey.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
