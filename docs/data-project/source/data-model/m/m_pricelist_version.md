---
title: "M_PRICELIST_VERSION"
order: 67
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.26a206
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRICELIST_VERSION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_PriceList_Version`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_pricelist_version_id` | Price List Version | numeric(10,0) | PK | yes | Identifies a unique instance of a Price List |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `m_pricelist_id` | Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | yes | Unique identifier of a Price List |
| `m_discountschema_id` | Discount Schema | numeric(10,0) | → [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | yes | Schema to calculate the trade discount percentage |
| `validfrom` | Valid from | timestamp without time zone |  | yes | Valid from including this date (first day) |
| `proccreate` | Create | character(1) |  |  | Create |
| `m_pricelist_version_base_id` | Base Price List | numeric(10,0) | → [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) |  | Source for Price list calculations |
| `m_pricelist_version_uu` | M_PriceList_Version_UU | character varying(36) |  |  | M_PriceList_Version_UU; default `NULL::character varying` |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_pricelist_version.m_pricelist_version_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | m_pricelist_version.m_discountschema_id → m_discountschema.m_discountschema_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | m_pricelist_version.m_pricelist_id → m_pricelist.m_pricelist_id | CASCADE |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | m_pricelist_version.m_pricelist_version_base_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |
| `I_PRICELIST` | i_pricelist.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | m_pricelist_version.m_pricelist_version_base_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |
| [M_PRICELIST_VERSION_TRL](../../../source/data-model/m/m_pricelist_version_trl.md) | m_pricelist_version_trl.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | CASCADE |
| [M_PRODUCTPRICE](../../../source/data-model/m/m_productprice.md) | m_productprice.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | CASCADE |
| [M_PRODUCTPRICEVENDORBREAK](../../../source/data-model/m/m_productpricevendorbreak.md) | m_productpricevendorbreak.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |
| `T_INVENTORYVALUE` | t_inventoryvalue.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | CASCADE |

```mermaid
erDiagram
  M_DISCOUNTSCHEMA ||--o{ M_PRICELIST_VERSION : ""
  M_PRICELIST ||--o{ M_PRICELIST_VERSION : ""
  M_PRICELIST_VERSION ||--o{ C_PROJECT : ""
  M_PRICELIST_VERSION ||--o{ I_PRICELIST : ""
  M_PRICELIST_VERSION ||--o{ M_PRICELIST_VERSION : ""
  M_PRICELIST_VERSION ||--o{ M_PRICELIST_VERSION_TRL : ""
  M_PRICELIST_VERSION ||--o{ M_PRODUCTPRICE : ""
  M_PRICELIST_VERSION ||--o{ M_PRODUCTPRICEVENDORBREAK : ""
  M_PRICELIST_VERSION ||--o{ T_INVENTORYVALUE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 7 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui.zk` |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) |
| routine | `m_product_substituterelated_v` |
| routine | `rv_m_forecast` |

## Schema history

21 change(s); the latest:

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
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PRICELIST_VERSION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_pricelist_version.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
