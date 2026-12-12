---
title: "Logical model — WS"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.d20e62
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — WS

Entities of area **WS** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  WS_WEBSERVICE {
    text help "Comment/Help"
    text value "Search Key"
    identifier ws_webservice_id PK "Web Service"
    text ws_webservice_uu "WS_WebService_UU"
  }
  WS_WEBSERVICEFIELDINPUT {
    identifier ad_column_id FK "Column"
    identifier ws_webservicefieldinput_id PK "Web Service Field Input"
    identifier ws_webservicetype_id FK "Web Service Type"
    identifier ad_reference_id FK "Reference"
    text columnname "DB Column Name"
    text identifierlogic "Identifier Logic"
    flag isidentifier "Identifier"
    flag isnullidentifier "Allow Null Value"
    text ws_webservicefieldinput_uu "WS_WebServiceFieldInput_UU"
    identifier ad_reference_value_id "Reference Key"
  }
  WS_WEBSERVICEFIELDOUTPUT {
    identifier ad_column_id FK "Column"
    identifier ws_webservicefieldoutput_id PK "Web Service Field Output"
    identifier ws_webservicetype_id FK "Web Service Type"
    text ws_webservicefieldoutput_uu "WS_WebServiceFieldOutput_UU"
  }
  WS_WEBSERVICEMETHOD {
    text help "Comment/Help"
    text value "Search Key"
    identifier ws_webservice_id FK "Web Service"
    identifier ws_webservicemethod_id PK "Web Service Method"
    text ws_webservicemethod_uu "WS_WebServiceMethod_UU"
  }
  WS_WEBSERVICETYPE {
    identifier ad_table_id FK "Table"
    text help "Comment/Help"
    text value "Search Key"
    identifier ws_webservice_id FK "Web Service"
    identifier ws_webservicemethod_id FK "Web Service Method"
    identifier ws_webservicetype_id PK "Web Service Type"
    text ws_webservicetype_uu "WS_WebServiceType_UU"
    text insertparameters "Create Default Parameters"
  }
  WS_WEBSERVICETYPEACCESS {
    identifier ad_role_id PK, FK "Role"
    flag isreadwrite "Read Write"
    identifier ws_webservicetype_id PK, FK "Web Service Type"
    text ws_webservicetypeaccess_uu "WS_WebServiceTypeAccess_UU"
  }
  WS_WEBSERVICE_PARA {
    text constantvalue "Constant Value"
    text parametername "Parameter Name"
    code parametertype "Parameter Type"
    identifier ws_webservice_para_id PK "Web Service Parameters"
    identifier ws_webservicetype_id FK "Web Service Type"
    text ws_webservice_para_uu "WS_WebService_Para_UU"
  }
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDINPUT : "Web Service Type"
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDOUTPUT : "Web Service Type"
  WS_WEBSERVICE |o--o{ WS_WEBSERVICEMETHOD : "Web Service"
  WS_WEBSERVICE ||--o{ WS_WEBSERVICETYPE : "Web Service"
  WS_WEBSERVICEMETHOD ||--o{ WS_WEBSERVICETYPE : "Web Service Method"
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICETYPEACCESS : "Web Service Type"
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICE_PARA : "Web Service Type"
```

**Coded columns** (their values and meanings are on the table page): [WS_WEBSERVICE_PARA.parametertype](../../source/data-model/ws/ws_webservice_para.md#codes).
