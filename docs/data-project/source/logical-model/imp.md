---
title: "Logical model — IMP"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.2bfdd3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — IMP

Entities of area **IMP** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  IMP_PROCESSOR {
    identifier imp_processor_id PK "Import Processor"
    identifier imp_processor_type_id FK "Import Processor Type"
    text value "Search Key"
    text help "Comment/Help"
    code frequencytype "Frequency Type"
    number frequency "Frequency"
    timestamp datelastrun "Date Last Run"
    timestamp datenextrun "Date Next Run"
    number keeplogdays "Days to keep Log"
    flag processing "Process Now"
    text host "Host"
    number port "Port"
    text account "Account"
    text passwordinfo "Password Info"
    text imp_processor_uu "IMP_Processor_UU"
  }
  IMP_PROCESSORPARAMETER {
    identifier imp_processorparameter_id PK "Import Processor Parameter"
    identifier imp_processor_id FK "Import Processor"
    text value "Search Key"
    text help "Comment/Help"
    text parametervalue "Parameter Value"
    text imp_processorparameter_uu "IMP_ProcessorParameter_UU"
  }
  IMP_PROCESSOR_TYPE {
    identifier imp_processor_type_id PK "Import Processor Type"
    text value "Search Key"
    text help "Comment/Help"
    text javaclass "Java Class"
    text imp_processor_type_uu "IMP_Processor_Type_UU"
  }
  IMP_PROCESSOR_TYPE ||--o{ IMP_PROCESSOR : "Import Processor Type"
  IMP_PROCESSOR ||--o{ IMP_PROCESSORPARAMETER : "Import Processor"
```

**Coded columns** (their values and meanings are on the table page): [IMP_PROCESSOR.frequencytype](../../source/data-model/imp/imp_processor.md#codes).
