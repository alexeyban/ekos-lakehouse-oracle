---
title: "M_FREIGHT"
order: 37
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.41fd54
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_FREIGHT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Freight`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_freight_id` | numeric(10,0) | PK | yes | Freight |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_shipper_id` | numeric(10,0) |  | yes | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `m_freightcategory_id` | numeric(10,0) |  | yes | Freight Category | [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) |  |  |
| `validfrom` | timestamp without time zone |  | yes | Valid from |  |  |  |
| `c_country_id` | numeric(10,0) |  |  | Country | [C_COUNTRY](../../../source/data-model/c/c_country.md) |  |  |
| `to_country_id` | numeric(10,0) |  |  | To |  |  |  |
| `c_region_id` | numeric(10,0) |  |  | Region | [C_REGION](../../../source/data-model/c/c_region.md) |  |  |
| `to_region_id` | numeric(10,0) |  |  | To | [C_REGION](../../../source/data-model/c/c_region.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `freightamt` | numeric |  | yes | Freight Amount |  |  |  |
| `m_freight_uu` | character varying(36) |  |  | M_Freight_UU |  |  |  |
| `maxweight` | numeric |  |  | Max Weight |  |  |  |
| `maxdimension` | numeric |  |  | Max Dimension |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | m_freight.c_country_id → c_country.c_country_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_freight.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_REGION](../../../source/data-model/c/c_region.md) | m_freight.c_region_id → c_region.c_region_id | NO ACTION |
| [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) | m_freight.m_freightcategory_id → m_freightcategory.m_freightcategory_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_freight.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_COUNTRY ||--o{ M_FREIGHT : ""
  C_CURRENCY ||--o{ M_FREIGHT : ""
  C_REGION ||--o{ M_FREIGHT : ""
  M_FREIGHTCATEGORY ||--o{ M_FREIGHT : ""
  M_SHIPPER ||--o{ M_FREIGHT : ""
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
| component | `org.adempiere.base` | read |  |  |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.m_freight.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
