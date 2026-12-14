---
title: "Inventory"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.1e4c4e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Inventory

Inventory: how one document leads to the next, from phys.Inventory (`m_inventory`) to inventory Transaction (`m_transaction`), step by step, and the marts that measure it. It covers stock counts, moves and production.

**The chain:** Phys.Inventory (`m_inventory`) → Inventory Move (`m_movement`) → Production (`m_production`) → Inventory Transaction (`m_transaction`)

```mermaid
flowchart LR
  M_INVENTORY["Phys.Inventory"]
  M_MOVEMENT["Inventory Move"]
  M_PRODUCTION["Production"]
  M_TRANSACTION["Inventory Transaction"]
  M_INVENTORY --> M_MOVEMENT
  M_MOVEMENT --> M_PRODUCTION
  M_PRODUCTION --> M_TRANSACTION
```

## Steps

1. **Phys.Inventory** (`m_inventory`): where the flow starts. Each one names its organization and document type. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/m_inventory.md).
2. **Inventory Move** (`m_movement`): follows the Phys.Inventory; no declared reference joins them (the application links them). Each one names its organization and document type. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/m_movement.md).
3. **Production** (`m_production`): follows the inventory move; no declared reference joins them (the application links them). Each one names its organization and document type. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/m_production.md).
4. **Inventory Transaction** (`m_transaction`): follows the production; no declared reference joins them (the application links them). Each one names its attribute set instance, locator and product.

## Measured by

No gold mart reads these tables yet: describe one to measure this flow.
