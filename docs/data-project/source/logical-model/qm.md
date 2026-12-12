---
title: "Logical model — QM"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.c56bd1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — QM

Entities of area **QM** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  QM_SPECIFICATION {
    identifier qm_specification_id PK "Quality Specification"
    text value "Search Key"
    identifier m_product_id FK "Product"
    identifier pp_product_bom_id FK "BOM &amp; Formula"
    identifier ad_workflow_id FK "Workflow"
    identifier m_attributeset_id FK "Attribute Set"
    timestamp validfrom "Valid from"
    timestamp validto "Valid to"
    text qm_specification_uu "QM_Specification_UU"
  }
  QM_SPECIFICATIONLINE {
    identifier qm_specificationline_id PK "QM Specification Line"
    number seqno "Sequence"
    identifier m_attribute_id FK "Attribute"
    text validfrom "Valid from"
    timestamp validto "Valid to"
    code andor "And/Or"
    text value "Search Key"
    code operation "Operation"
    identifier qm_specification_id FK "Quality Specification"
    text qm_specificationline_uu "QM_SpecificationLine_UU"
  }
  QM_SPECIFICATION |o--o{ QM_SPECIFICATIONLINE : "Quality Specification"
```

**Coded columns** (their values and meanings are on the table page): [QM_SPECIFICATIONLINE.andor](../../source/data-model/qm/qm_specificationline.md#codes), [QM_SPECIFICATIONLINE.operation](../../source/data-model/qm/qm_specificationline.md#codes).
