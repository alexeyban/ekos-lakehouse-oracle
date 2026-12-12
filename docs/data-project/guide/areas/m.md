---
title: "Materials and inventory"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.f53a26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Materials and inventory

The materials and inventory area groups 14 core entities described in this guide; 105 other business table(s) of the area are in the reference.

## Core entities

- [Shipment/Receipt](../../guide/entities/m_inout.md) — 78 column(s)
- [RMA](../../guide/entities/m_rma.md) — 31 column(s)
- [Phys.Inventory](../../guide/entities/m_inventory.md) — 35 column(s)
- [Inventory Move](../../guide/entities/m_movement.md) — 47 column(s)
- [Production](../../guide/entities/m_production.md) — 41 column(s)
- [Product Category](../../guide/entities/m_product_category.md) — 19 column(s)
- [Requisition](../../guide/entities/m_requisition.md) — 27 column(s)
- [Ship/Receipt Confirmation](../../guide/entities/m_inoutconfirm.md) — 25 column(s)
- [Move Confirm](../../guide/entities/m_movementconfirm.md) — 19 column(s)
- [Discount Schema](../../guide/entities/m_discountschema.md) — 19 column(s)
- [M promotion](../../guide/entities/m_promotion.md) — 13 column(s)
- [Distribution List](../../guide/entities/m_distributionlist.md) — 14 column(s)
- [Forecast](../../guide/entities/m_forecast.md) — 17 column(s)
- [Package](../../guide/entities/m_package.md) — 72 column(s)

```mermaid
flowchart LR
  M_INOUT["Shipment/Receipt"]
  M_RMA["RMA"]
  M_INVENTORY["Phys.Inventory"]
  M_MOVEMENT["Inventory Move"]
  M_PRODUCTION["Production"]
  M_PRODUCT_CATEGORY["Product Category"]
  M_REQUISITION["Requisition"]
  M_INOUTCONFIRM["Ship/Receipt Confirmation"]
  M_MOVEMENTCONFIRM["Move Confirm"]
  M_INOUT --> M_INOUTCONFIRM
  M_INOUT --> M_RMA
  M_INVENTORY --> M_INOUTCONFIRM
  M_INVENTORY --> M_MOVEMENTCONFIRM
  M_MOVEMENT --> M_MOVEMENTCONFIRM
  M_RMA --> M_INOUT
```

An arrow points from a record to the records that refer to it.

## Other tables (tier 2 and 3)

The area's every table, with its columns and keys: [Materials and inventory](../../source/data-model/m/index.md).
