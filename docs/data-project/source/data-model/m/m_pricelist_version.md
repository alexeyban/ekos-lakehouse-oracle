---
title: "M_PRICELIST_VERSION"
order: 67
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c08cc3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRICELIST_VERSION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_PriceList_Version`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_pricelist_version_id` | numeric(10,0) | PK | yes | Price List Version |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_pricelist_id` | numeric(10,0) |  | yes | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `m_discountschema_id` | numeric(10,0) |  | yes | Discount Schema | [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  |
| `validfrom` | timestamp without time zone |  | yes | Valid from |  |  |  |
| `proccreate` | character(1) |  |  | Create |  |  |  |
| `m_pricelist_version_base_id` | numeric(10,0) |  |  | Base Price List | [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) |  |  |
| `m_pricelist_version_uu` | character varying(36) |  |  | M_PriceList_Version_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) | read |  |  |
| routine | `m_product_substituterelated_v` | read |  |  |
| routine | `rv_m_forecast` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.m_pricelist_version.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
