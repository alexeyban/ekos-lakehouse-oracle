---
title: "Logical model — TESTUU"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 1.59bc4d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Logical model — TESTUU

Entities of area **TESTUU** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  TESTUU_TRL {
    identifier ad_language PK, FK
    text help
    text istranslated
    text testuu_trl_uu
    identifier testuu_uu PK, FK
  }
```
