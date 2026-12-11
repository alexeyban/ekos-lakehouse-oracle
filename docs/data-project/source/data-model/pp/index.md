---
title: "Area PP"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2f5255
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area PP

24 table(s), 24 in scope.

```mermaid
erDiagram
  PP_COST_COLLECTOR ||--o{ PP_COST_COLLECTOR : ""
  PP_COST_COLLECTOR ||--o{ PP_COST_COLLECTORMA : ""
  PP_ORDER ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER ||--o{ PP_MRP : ""
  PP_ORDER ||--o{ PP_ORDER_BOM : ""
  PP_ORDER ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER ||--o{ PP_ORDER_COST : ""
  PP_ORDER ||--o{ PP_ORDER_NODE : ""
  PP_ORDER ||--o{ PP_ORDER_NODENEXT : ""
  PP_ORDER ||--o{ PP_ORDER_NODE_ASSET : ""
  PP_ORDER ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER ||--o{ PP_ORDER_WORKFLOW : ""
  PP_ORDER_BOM ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER_BOM ||--o{ PP_ORDER_BOM_TRL : ""
  PP_ORDER_BOMLINE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_BOMLINE ||--o{ PP_MRP : ""
  PP_ORDER_BOMLINE ||--o{ PP_ORDER_BOMLINE_TRL : ""
  PP_ORDER_NODE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODENEXT : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_ASSET : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_TRL : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_WORKFLOW : ""
  PP_ORDER_WORKFLOW ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE_ASSET : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_WORKFLOW_TRL : ""
  PP_PRODUCT_BOM ||--o{ PP_ORDER : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_BOMLINE : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_BOM_TRL : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_PLANNING : ""
  PP_PRODUCT_BOMLINE ||--o{ PP_PRODUCT_BOMLINE_TRL : ""
  PP_ORDER_BOMLINEMA {
  }
  PP_WF_NODE_ASSET {
  }
  PP_WF_NODE_PRODUCT {
  }
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | business | in |  |  |
| [PP_COST_COLLECTORMA](../../../source/data-model/pp/pp_cost_collectorma.md) | business | in |  |  |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | business | in |  |  |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | business | in |  |  |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | business | in |  |  |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | business | in |  |  |
| [PP_ORDER_BOMLINEMA](../../../source/data-model/pp/pp_order_bomlinema.md) | unclassified | in |  |  |
| [PP_ORDER_BOMLINE_TRL](../../../source/data-model/pp/pp_order_bomline_trl.md) | translation | in |  |  |
| [PP_ORDER_BOM_TRL](../../../source/data-model/pp/pp_order_bom_trl.md) | translation | in |  |  |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | business | in |  |  |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | business | in |  |  |
| [PP_ORDER_NODENEXT](../../../source/data-model/pp/pp_order_nodenext.md) | business | in |  |  |
| [PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) | business | in |  |  |
| [PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) | business | in |  |  |
| [PP_ORDER_NODE_TRL](../../../source/data-model/pp/pp_order_node_trl.md) | translation | in |  |  |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | business | in |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../../source/data-model/pp/pp_order_workflow_trl.md) | translation | in |  |  |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | business | in |  |  |
| [PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) | business | in |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../../source/data-model/pp/pp_product_bomline_trl.md) | translation | in |  |  |
| [PP_PRODUCT_BOM_TRL](../../../source/data-model/pp/pp_product_bom_trl.md) | translation | in |  |  |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | business | in |  |  |
| [PP_WF_NODE_ASSET](../../../source/data-model/pp/pp_wf_node_asset.md) | business | in |  |  |
| [PP_WF_NODE_PRODUCT](../../../source/data-model/pp/pp_wf_node_product.md) | business | in |  |  |
