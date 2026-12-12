---
title: "Area WS"
order: 29
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e091c6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area WS

7 table(s), 7 in scope.

```mermaid
erDiagram
  WS_WEBSERVICE ||--o{ WS_WEBSERVICEMETHOD : ""
  WS_WEBSERVICE ||--o{ WS_WEBSERVICETYPE : ""
  WS_WEBSERVICEMETHOD ||--o{ WS_WEBSERVICETYPE : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDINPUT : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDOUTPUT : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICETYPEACCESS : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICE_PARA : ""
```

class: business (all 7 rows).

scope: in (all 7 rows).

| table |
|---|
| [WS_WEBSERVICE](../../../source/data-model/ws/ws_webservice.md) |
| [WS_WEBSERVICEFIELDINPUT](../../../source/data-model/ws/ws_webservicefieldinput.md) |
| [WS_WEBSERVICEFIELDOUTPUT](../../../source/data-model/ws/ws_webservicefieldoutput.md) |
| [WS_WEBSERVICEMETHOD](../../../source/data-model/ws/ws_webservicemethod.md) |
| [WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) |
| [WS_WEBSERVICETYPEACCESS](../../../source/data-model/ws/ws_webservicetypeaccess.md) |
| [WS_WEBSERVICE_PARA](../../../source/data-model/ws/ws_webservice_para.md) |
