---
title: "Area ASP"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a86c69
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area ASP

13 table(s), 13 in scope.

```mermaid
erDiagram
  ASP_LEVEL ||--o{ ASP_CLIENTLEVEL : ""
  ASP_LEVEL ||--o{ ASP_FORM : ""
  ASP_LEVEL ||--o{ ASP_PROCESS : ""
  ASP_LEVEL ||--o{ ASP_REF_LIST : ""
  ASP_LEVEL ||--o{ ASP_TASK : ""
  ASP_LEVEL ||--o{ ASP_WINDOW : ""
  ASP_LEVEL ||--o{ ASP_WORKFLOW : ""
  ASP_MODULE ||--o{ ASP_CLIENTLEVEL : ""
  ASP_MODULE ||--o{ ASP_LEVEL : ""
  ASP_PROCESS ||--o{ ASP_PROCESS_PARA : ""
  ASP_TAB ||--o{ ASP_FIELD : ""
  ASP_WINDOW ||--o{ ASP_TAB : ""
  ASP_CLIENTEXCEPTION {
  }
```

class: business (all 13 rows).

scope: in (all 13 rows).

| table |
|---|
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) |
| [ASP_CLIENTLEVEL](../../../source/data-model/asp/asp_clientlevel.md) |
| [ASP_FIELD](../../../source/data-model/asp/asp_field.md) |
| [ASP_FORM](../../../source/data-model/asp/asp_form.md) |
| [ASP_LEVEL](../../../source/data-model/asp/asp_level.md) |
| [ASP_MODULE](../../../source/data-model/asp/asp_module.md) |
| [ASP_PROCESS](../../../source/data-model/asp/asp_process.md) |
| [ASP_PROCESS_PARA](../../../source/data-model/asp/asp_process_para.md) |
| [ASP_REF_LIST](../../../source/data-model/asp/asp_ref_list.md) |
| [ASP_TAB](../../../source/data-model/asp/asp_tab.md) |
| [ASP_TASK](../../../source/data-model/asp/asp_task.md) |
| [ASP_WINDOW](../../../source/data-model/asp/asp_window.md) |
| [ASP_WORKFLOW](../../../source/data-model/asp/asp_workflow.md) |
