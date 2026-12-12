---
title: "Logical model — K"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.0d7360
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — K

Entities of area **K** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  K_CATEGORY {
    identifier k_category_id PK
    text help
    text k_category_uu
  }
  K_CATEGORYVALUE {
    identifier k_categoryvalue_id PK
    identifier k_category_id FK
    text k_categoryvalue_uu
  }
  K_COMMENT {
    identifier k_comment_id PK
    identifier k_entry_id FK
    number rating
    text ispublic
    identifier ad_session_id FK
    text textmsg
    text k_comment_uu
  }
  K_ENTRY {
    identifier k_entry_id PK
    identifier k_topic_id FK
    number rating
    text ispublic
    text keywords
    identifier k_source_id FK
    text descriptionurl
    timestamp validto
    identifier ad_session_id FK
    text textmsg
    text k_entry_uu
  }
  K_ENTRYCATEGORY {
    identifier k_category_id PK, FK
    identifier k_entry_id PK, FK
    identifier k_categoryvalue_id FK
    text k_entrycategory_uu
  }
  K_ENTRYRELATED {
    identifier k_entry_id PK, FK
    identifier k_entryrelated_id PK
    text k_entryrelated_uu
  }
  K_INDEX {
    identifier k_index_id PK
    text keyword
    text excerpt
    identifier ad_table_id FK
    identifier record_id
    timestamp sourceupdated
    identifier cm_webproject_id FK
    identifier r_requesttype_id FK
    identifier c_doctype_id FK
    text k_index_uu
  }
  K_INDEXSTOP {
    identifier k_indexstop_id PK
    text keyword
    text ismanual
    identifier cm_webproject_id FK
    identifier r_requesttype_id FK
    identifier c_doctype_id FK
    text k_indexstop_uu
  }
  K_SOURCE {
    identifier k_source_id PK
    text descriptionurl
    text k_source_uu
  }
  K_SYNONYM {
    identifier k_synonym_id PK
    text synonymname
    identifier ad_language FK
    text k_synonym_uu
  }
  K_TOPIC {
    identifier k_topic_id PK
    text help
    identifier k_type_id FK
    text ispublic
    text ispublicwrite
    text k_topic_uu
  }
  K_TYPE {
    identifier k_type_id PK
    text help
    text ispublic
    text ispublicwrite
    text k_type_uu
  }
  K_CATEGORY ||--o{ K_CATEGORYVALUE : "K_CATEGORY_ID"
  K_ENTRY ||--o{ K_COMMENT : "K_ENTRY_ID"
  K_SOURCE |o--o{ K_ENTRY : "K_SOURCE_ID"
  K_TOPIC ||--o{ K_ENTRY : "K_TOPIC_ID"
  K_CATEGORY ||--o{ K_ENTRYCATEGORY : "K_CATEGORY_ID"
  K_CATEGORYVALUE ||--o{ K_ENTRYCATEGORY : "K_CATEGORYVALUE_ID"
  K_ENTRY ||--o{ K_ENTRYCATEGORY : "K_ENTRY_ID"
  K_ENTRY ||--o{ K_ENTRYRELATED : "K_ENTRY_ID"
  K_TYPE ||--o{ K_TOPIC : "K_TYPE_ID"
```
