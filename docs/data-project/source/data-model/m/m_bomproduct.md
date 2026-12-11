---
title: "M_BOMPRODUCT"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dfb37e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_BOMPRODUCT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_bomproduct_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `line` | numeric(10,0) |  | yes |  |  |  |  |
| `m_bom_id` | numeric(10,0) |  | yes |  |  |  |  |
| `bomproducttype` | character(1) |  | yes |  |  |  |  |
| `isphantom` | character(1) |  | yes |  |  |  |  |
| `m_productbom_id` | numeric(10,0) |  |  |  |  |  |  |
| `m_changenotice_id` | numeric(10,0) |  |  |  |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  |  |  |  |  |
| `m_bomalternative_id` | numeric(10,0) |  |  |  |  |  |  |
| `bomqty` | numeric |  | yes |  |  |  |  |
| `description` | character varying(255) |  |  |  |  |  |  |
| `help` | character varying(2000) |  |  |  |  |  |  |
| `m_productoperation_id` | numeric(10,0) |  |  |  |  |  |  |
| `seqno` | numeric(10,0) |  |  |  |  |  |  |
| `leadtimeoffset` | numeric(10,0) |  | yes |  |  |  |  |
| `m_bomproduct_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.m_bomproduct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
