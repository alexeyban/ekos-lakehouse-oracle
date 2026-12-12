---
title: "M_EDI"
order: 33
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f3c437
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_EDI

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `m_edi_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `c_bp_edi_id` | numeric(10,0) | → [C_BP_EDI](../../../source/data-model/c/c_bp_edi.md) | yes |  |
| `documentno` | character varying(30) |  | yes |  |
| `line` | numeric(10,0) |  | yes |  |
| `trxtype` | character(1) |  | yes |  |
| `edistatus` | character(1) |  | yes |  |
| `m_warehouse_id` | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  |
| `m_product_id` | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  |
| `request_qty` | numeric |  | yes | default `0` |
| `request_shipdate` | timestamp without time zone |  | yes |  |
| `request_price` | numeric |  |  | default `0` |
| `trxsent` | timestamp without time zone |  | yes |  |
| `trxreceived` | timestamp without time zone |  |  |  |
| `reply_received` | timestamp without time zone |  |  |  |
| `reply_qtyconfirmed` | numeric |  |  | default `0` |
| `reply_qtyavailable` | numeric |  |  | default `0` |
| `reply_shipdate` | timestamp without time zone |  |  |  |
| `reply_price` | numeric |  |  | default `0` |
| `reply_remarks` | character varying(2000) |  |  |  |
| `processed` | character(1) |  | yes | default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `m_edi.m_edi_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_edi.m_edi_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BP_EDI](../../../source/data-model/c/c_bp_edi.md) | m_edi.c_bp_edi_id → c_bp_edi.c_bp_edi_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_edi.m_product_id → m_product.m_product_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_edi.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_EDI_INFO](../../../source/data-model/m/m_edi_info.md) | m_edi_info.m_edi_id → m_edi.m_edi_id | NO ACTION |

```mermaid
erDiagram
  C_BP_EDI ||--o{ M_EDI : ""
  M_EDI ||--o{ M_EDI_INFO : ""
  M_PRODUCT ||--o{ M_EDI : ""
  M_WAREHOUSE ||--o{ M_EDI : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | REPLY_REMARKS | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_edi.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
