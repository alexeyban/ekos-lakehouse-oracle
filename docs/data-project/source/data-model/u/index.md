---
title: "Area U"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.28be09
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area U

5 table(s), 5 in scope.

```mermaid
erDiagram
  U_WEBMENU ||--o{ U_ROLEMENU : ""
  U_WEBMENU ||--o{ U_WEBMENU : ""
  U_BLACKLISTCHEQUE {
  }
  U_POSTERMINAL {
  }
  U_WEB_PROPERTIES {
  }
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [U_BLACKLISTCHEQUE](../../../source/data-model/u/u_blacklistcheque.md) | business | in |  |  |
| [U_POSTERMINAL](../../../source/data-model/u/u_posterminal.md) | business | in |  |  |
| [U_ROLEMENU](../../../source/data-model/u/u_rolemenu.md) | business | in |  |  |
| [U_WEBMENU](../../../source/data-model/u/u_webmenu.md) | business | in |  |  |
| [U_WEB_PROPERTIES](../../../source/data-model/u/u_web_properties.md) | business | in |  |  |
