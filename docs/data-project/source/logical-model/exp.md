---
title: "Logical model — EXP"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.95e3bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — EXP

Entities of area **EXP** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  EXP_FORMAT {
    identifier exp_format_id PK "Export Format"
    text value "Search Key"
    text help "Comment/Help"
    identifier ad_table_id FK "Table"
    text whereclause "Sql WHERE"
    text testimportmodel "Test Import Model"
    text version "Version"
    flag processing "Process Now"
    text testexportmodel "Test Export Model"
    text exp_format_uu "EXP_Format_UU"
  }
  EXP_FORMATLINE {
    identifier exp_formatline_id PK "Format Line"
    text value "Search Key"
    text help "Comment/Help"
    identifier exp_format_id "Export Format"
    number position "Position"
    flag ismandatory "Mandatory"
    code type "Type"
    identifier ad_column_id FK "Column"
    identifier exp_embeddedformat_id FK "Embedded Format"
    flag ispartuniqueindex "Is Part Unique Index"
    text dateformat "Date Format"
    text exp_formatline_uu "EXP_FormatLine_UU"
  }
  EXP_PROCESSOR {
    identifier exp_processor_id PK "Export Processor"
    identifier exp_processor_type_id FK "Export Processor Type"
    text value "Search Key"
    text help "Comment/Help"
    text host "Host"
    number port "Port"
    text account "Account"
    text passwordinfo "Password Info"
    text exp_processor_uu "EXP_Processor_UU"
  }
  EXP_PROCESSORPARAMETER {
    identifier exp_processorparameter_id PK "Processor Parameter"
    identifier exp_processor_id FK "Export Processor"
    text value "Search Key"
    text help "Comment/Help"
    text parametervalue "Parameter Value"
    text exp_processorparameter_uu "EXP_ProcessorParameter_UU"
  }
  EXP_PROCESSOR_TYPE {
    identifier exp_processor_type_id PK "Export Processor Type"
    text value "Search Key"
    text help "Comment/Help"
    text javaclass "Java Class"
    text exp_processor_type_uu "EXP_Processor_Type_UU"
  }
  EXP_FORMAT |o--o{ EXP_FORMATLINE : "Embedded Format"
  EXP_PROCESSOR_TYPE ||--o{ EXP_PROCESSOR : "Export Processor Type"
  EXP_PROCESSOR ||--o{ EXP_PROCESSORPARAMETER : "Export Processor"
```

**Coded columns** (their values and meanings are on the table page): [EXP_FORMATLINE.type](../../source/data-model/exp/exp_formatline.md#codes).
