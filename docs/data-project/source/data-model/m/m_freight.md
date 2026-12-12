---
title: "M_FREIGHT"
order: 37
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dd0d0f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_FREIGHT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Freight`, access level 3 - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_freight_id` | Freight | numeric(10,0) | PK | yes | Freight Rate |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | yes | Method or manner of product delivery |
| `m_freightcategory_id` | Freight Category | numeric(10,0) | → [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) | yes | Category of the Freight |
| `validfrom` | Valid from | timestamp without time zone |  | yes | Valid from including this date (first day) |
| `c_country_id` | Country | numeric(10,0) | → [C_COUNTRY](../../../source/data-model/c/c_country.md) |  | Country |
| `to_country_id` | To | numeric(10,0) |  |  | Receiving Country |
| `c_region_id` | Region | numeric(10,0) | → [C_REGION](../../../source/data-model/c/c_region.md) |  | Identifies a geographical Region |
| `to_region_id` | To | numeric(10,0) | → [C_REGION](../../../source/data-model/c/c_region.md) (code) |  | Receiving Region |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes | The Currency for this record |
| `freightamt` | Freight Amount | numeric |  | yes | Freight Amount; default `0` |
| `m_freight_uu` | M_Freight_UU | character varying(36) |  |  | M_Freight_UU; default `NULL::character varying` |
| `maxweight` | Max Weight | numeric |  |  | Max Weight |
| `maxdimension` | Max Dimension | numeric |  |  | Max Dimension |

values is given for 1 of 20 rows only: `isactive` (`Y` yes, `N` no).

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_freight.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
