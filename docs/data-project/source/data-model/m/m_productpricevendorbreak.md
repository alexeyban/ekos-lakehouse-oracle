---
title: "M_PRODUCTPRICEVENDORBREAK"
order: 77
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a7ba30
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRODUCTPRICEVENDORBREAK

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ProductPriceVendorBreak`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `breakvalue` | numeric |  | yes | Break Value |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_pricelist_version_id` | numeric(10,0) |  | yes | Price List Version | [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `pricelimit` | numeric |  | yes | Limit Price |  |  |  |
| `pricelist` | numeric |  | yes | List Price |  |  |  |
| `pricestd` | numeric |  | yes | Standard Price |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_productpricevendorbreak_id` | numeric(10,0) | PK | yes | Product Price Break |  |  |  |
| `m_productpricevendorbreak_uu` | character varying(36) |  |  | M_ProductPriceVendorBreak_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_productpricevendorbreak.m_productpricevendorbreak_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_productpricevendorbreak.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | m_productpricevendorbreak.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_productpricevendorbreak.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_BPARTNER ||--o{ M_PRODUCTPRICEVENDORBREAK : ""
  M_PRICELIST_VERSION ||--o{ M_PRODUCTPRICEVENDORBREAK : ""
  M_PRODUCT ||--o{ M_PRODUCTPRICEVENDORBREAK : ""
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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PRODUCTPRICEVENDORBREAK_UU | IDEMPIERE-3862 |
| 2015-05-27T12:38 | i2.1 | `create_index` |  | IDEMPIERE-2540 |
| 2015-05-27T12:38 | i2.1 | `create_index` |  | IDEMPIERE-2540 |
| 2015-03-25T12:55 | i2.1 | `modify_column` | C_BPartner_ID | IDEMPIERE-2540 |
| 2015-03-25T12:55 | i2.1 | `modify_column` | C_BPartner_ID | IDEMPIERE-2540 |
| 2015-03-25T12:55 | i2.1 | `drop_constraint` |  | IDEMPIERE-2540 |

## Notes

<!-- ekos:manual id="table.m_productpricevendorbreak.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
