---
title: "Logical model — ASP"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.b1769a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — ASP

Entities of area **ASP** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  ASP_CLIENTEXCEPTION {
    identifier ad_field_id FK "Field"
    identifier ad_form_id FK "Special Form"
    identifier ad_process_id FK "Process"
    identifier ad_process_para_id FK "Process Parameter"
    identifier ad_tab_id FK "Tab"
    identifier ad_task_id FK "OS Task"
    identifier ad_wf_node_id FK "Node"
    identifier ad_window_id FK "Window"
    identifier ad_workflow_id FK "Workflow"
    identifier asp_clientexception_id PK "Tenant Exception"
    code asp_status "ASP Status"
    text asp_clientexception_uu "ASP_ClientException_UU"
  }
  ASP_CLIENTLEVEL {
    identifier asp_clientlevel_id PK "Tenant Level"
    identifier asp_level_id FK "ASP Level"
    identifier asp_module_id FK "ASP Module"
    text help "Comment/Help"
    text asp_clientlevel_uu "ASP_ClientLevel_UU"
  }
  ASP_FIELD {
    identifier ad_field_id FK "Field"
    code asp_status "ASP Status"
    identifier asp_field_id PK "ASP Field"
    identifier asp_tab_id FK "ASP Tab"
    text asp_field_uu "ASP_Field_UU"
  }
  ASP_FORM {
    identifier ad_form_id FK "Special Form"
    identifier asp_level_id FK "ASP Level"
    code asp_status "ASP Status"
    identifier asp_form_id PK "ASP Form"
    text asp_form_uu "ASP_Form_UU"
  }
  ASP_LEVEL {
    identifier asp_level_id PK "ASP Level"
    identifier asp_module_id FK "ASP Module"
    text help "Comment/Help"
    flag processing "Process Now"
    text value "Search Key"
    text asp_level_uu "ASP_Level_UU"
  }
  ASP_MODULE {
    identifier asp_module_id PK "ASP Module"
    text help "Comment/Help"
    text value "Search Key"
    text asp_module_uu "ASP_Module_UU"
  }
  ASP_PROCESS {
    identifier ad_process_id FK "Process"
    identifier asp_level_id FK "ASP Level"
    code asp_status "ASP Status"
    identifier asp_process_id PK "ASP Process"
    text asp_process_uu "ASP_Process_UU"
  }
  ASP_PROCESS_PARA {
    identifier ad_process_para_id FK "Process Parameter"
    code asp_status "ASP Status"
    identifier asp_process_para_id PK "ASP Process Parameter"
    identifier asp_process_id FK "ASP Process"
    text asp_process_para_uu "ASP_Process_Para_UU"
  }
  ASP_REF_LIST {
    identifier ad_reference_id FK "Reference"
    identifier ad_ref_list_id FK "Reference List"
    identifier asp_level_id FK "ASP Level"
    identifier asp_ref_list_id PK "ASP_Ref_List"
    text asp_ref_list_uu "ASP_Ref_List_UU"
    code asp_status "ASP Status"
  }
  ASP_TAB {
    identifier ad_tab_id FK "Tab"
    code asp_status "ASP Status"
    flag allfields "All Fields"
    flag processing "Process Now"
    identifier asp_tab_id PK "ASP Tab"
    identifier asp_window_id FK "ASP Window"
    text asp_tab_uu "ASP_Tab_UU"
  }
  ASP_TASK {
    identifier ad_task_id FK "OS Task"
    identifier asp_level_id FK "ASP Level"
    code asp_status "ASP Status"
    identifier asp_task_id PK "ASP Task"
    text asp_task_uu "ASP_Task_UU"
  }
  ASP_WINDOW {
    identifier ad_window_id FK "Window"
    identifier asp_level_id FK "ASP Level"
    code asp_status "ASP Status"
    identifier asp_window_id PK "ASP Window"
    text asp_window_uu "ASP_Window_UU"
  }
  ASP_WORKFLOW {
    identifier ad_workflow_id FK "Workflow"
    identifier asp_level_id FK "ASP Level"
    code asp_status "ASP Status"
    identifier asp_workflow_id PK "ASP Workflow"
    text asp_workflow_uu "ASP_Workflow_UU"
  }
  ASP_LEVEL ||--o{ ASP_CLIENTLEVEL : "ASP Level"
  ASP_MODULE ||--o{ ASP_CLIENTLEVEL : "ASP Module"
  ASP_TAB |o--o{ ASP_FIELD : "ASP Tab"
  ASP_LEVEL ||--o{ ASP_FORM : "ASP Level"
  ASP_MODULE ||--o{ ASP_LEVEL : "ASP Module"
  ASP_LEVEL ||--o{ ASP_PROCESS : "ASP Level"
  ASP_PROCESS |o--o{ ASP_PROCESS_PARA : "ASP Process"
  ASP_LEVEL ||--o{ ASP_REF_LIST : "ASP Level"
  ASP_WINDOW |o--o{ ASP_TAB : "ASP Window"
  ASP_LEVEL ||--o{ ASP_TASK : "ASP Level"
  ASP_LEVEL ||--o{ ASP_WINDOW : "ASP Level"
  ASP_LEVEL ||--o{ ASP_WORKFLOW : "ASP Level"
```

**Coded columns** (their values and meanings are on the table page): [ASP_CLIENTEXCEPTION.asp_status](../../source/data-model/asp/asp_clientexception.md#codes), [ASP_FIELD.asp_status](../../source/data-model/asp/asp_field.md#codes), [ASP_FORM.asp_status](../../source/data-model/asp/asp_form.md#codes), [ASP_PROCESS.asp_status](../../source/data-model/asp/asp_process.md#codes), [ASP_PROCESS_PARA.asp_status](../../source/data-model/asp/asp_process_para.md#codes), [ASP_REF_LIST.asp_status](../../source/data-model/asp/asp_ref_list.md#codes), [ASP_TAB.asp_status](../../source/data-model/asp/asp_tab.md#codes), [ASP_TASK.asp_status](../../source/data-model/asp/asp_task.md#codes), [ASP_WINDOW.asp_status](../../source/data-model/asp/asp_window.md#codes), [ASP_WORKFLOW.asp_status](../../source/data-model/asp/asp_workflow.md#codes).
