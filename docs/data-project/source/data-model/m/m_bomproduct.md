---
title: "M_BOMPRODUCT"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.193d49
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_BOMPRODUCT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `m_bomproduct_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `line` | numeric(10,0) |  | yes | default `0` |
| `m_bom_id` | numeric(10,0) | → [M_BOM](../../../source/data-model/m/m_bom.md) | yes |  |
| `bomproducttype` | character(1) |  | yes |  |
| `isphantom` | character(1) |  | yes | default `'N'::bpchar` |
| `m_productbom_id` | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_changenotice_id` | numeric(10,0) | → [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_bomalternative_id` | numeric(10,0) | → [M_BOMALTERNATIVE](../../../source/data-model/m/m_bomalternative.md) |  |  |
| `bomqty` | numeric |  | yes | default `0` |
| `description` | character varying(255) |  |  |  |
| `help` | character varying(2000) |  |  |  |
| `m_productoperation_id` | numeric(10,0) | → [M_PRODUCTOPERATION](../../../source/data-model/m/m_productoperation.md) |  |  |
| `seqno` | numeric(10,0) |  |  | default `0` |
| `leadtimeoffset` | numeric(10,0) |  | yes | default `0` |
| `m_bomproduct_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_bomproduct.m_bomproduct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_bomproduct.m_bomproduct_isphantom_check` | `isphantom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_bomproduct.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_BOM](../../../source/data-model/m/m_bom.md) | m_bomproduct.m_bom_id → m_bom.m_bom_id | CASCADE |
| [M_BOMALTERNATIVE](../../../source/data-model/m/m_bomalternative.md) | m_bomproduct.m_bomalternative_id → m_bomalternative.m_bomalternative_id | NO ACTION |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | m_bomproduct.m_changenotice_id → m_changenotice.m_changenotice_id | SET NULL |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_bomproduct.m_productbom_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTOPERATION](../../../source/data-model/m/m_productoperation.md) | m_bomproduct.m_productoperation_id → m_productoperation.m_productoperation_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_ATTRIBUTESETINSTANCE ||--o{ M_BOMPRODUCT : ""
  M_BOM ||--o{ M_BOMPRODUCT : ""
  M_BOMALTERNATIVE ||--o{ M_BOMPRODUCT : ""
  M_CHANGENOTICE ||--o{ M_BOMPRODUCT : ""
  M_PRODUCT ||--o{ M_BOMPRODUCT : ""
  M_PRODUCTOPERATION ||--o{ M_BOMPRODUCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

23 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (tmp_col_3_tmp).

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_bomproduct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
