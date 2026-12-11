---
title: "Area CM"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8b7fd4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area CM

38 table(s), 37 in scope.

```mermaid
erDiagram
  CM_ACCESSPROFILE ||--o{ CM_ACCESSCONTAINER : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTBPGROUP : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTROLE : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSMEDIA : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSNEWSCHANNEL : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSSTAGE : ""
  CM_AD_CAT ||--o{ CM_AD : ""
  CM_AD_CAT ||--o{ CM_TEMPLATE_AD_CAT : ""
  CM_CHAT ||--o{ CM_CHATENTRY : ""
  CM_CHAT ||--o{ CM_CHATUPDATE : ""
  CM_CHATENTRY ||--o{ CM_CHATENTRY : ""
  CM_CHATTYPE ||--o{ CM_CHAT : ""
  CM_CHATTYPE ||--o{ CM_CHATTYPEUPDATE : ""
  CM_CONTAINER ||--o{ CM_ACCESSCONTAINER : ""
  CM_CONTAINER ||--o{ CM_CONTAINER : ""
  CM_CONTAINER ||--o{ CM_CONTAINERTTABLE : ""
  CM_CONTAINER ||--o{ CM_CONTAINER_ELEMENT : ""
  CM_CONTAINER ||--o{ CM_WEBPROJECT_DOMAIN : ""
  CM_CSTAGE ||--o{ CM_ACCESSSTAGE : ""
  CM_CSTAGE ||--o{ CM_CSTAGE : ""
  CM_CSTAGE ||--o{ CM_CSTAGETTABLE : ""
  CM_CSTAGE ||--o{ CM_CSTAGE_ELEMENT : ""
  CM_MEDIA ||--o{ CM_ACCESSMEDIA : ""
  CM_MEDIA ||--o{ CM_AD : ""
  CM_MEDIA ||--o{ CM_MEDIADEPLOY : ""
  CM_MEDIA_SERVER ||--o{ CM_MEDIADEPLOY : ""
  CM_NEWSCHANNEL ||--o{ CM_ACCESSNEWSCHANNEL : ""
  CM_TEMPLATE ||--o{ CM_CONTAINER : ""
  CM_TEMPLATE ||--o{ CM_CSTAGE : ""
  CM_TEMPLATE ||--o{ CM_TEMPLATETABLE : ""
  CM_TEMPLATE ||--o{ CM_TEMPLATE_AD_CAT : ""
  CM_TEMPLATETABLE ||--o{ CM_CONTAINERTTABLE : ""
  CM_TEMPLATETABLE ||--o{ CM_CSTAGETTABLE : ""
  CM_WEBPROJECT ||--o{ CM_AD_CAT : ""
  CM_WEBPROJECT ||--o{ CM_BROADCASTSERVER : ""
  CM_WEBPROJECT ||--o{ CM_CONTAINER : ""
  CM_WEBPROJECT ||--o{ CM_CSTAGE : ""
  CM_WEBPROJECT ||--o{ CM_MEDIA : ""
  CM_WEBPROJECT ||--o{ CM_MEDIA_SERVER : ""
  CM_WEBPROJECT ||--o{ CM_NEWSCHANNEL : ""
  CM_WEBPROJECT ||--o{ CM_TEMPLATE : ""
  CM_WEBPROJECT ||--o{ CM_WEBPROJECT_DOMAIN : ""
```

The diagram shows the 30 most connected tables; 7 more are listed below.

| table | class | scope | rows | description |
|---|---|---|---|---|
| [CM_ACCESSCONTAINER](../../../source/data-model/cm/cm_accesscontainer.md) | business | in |  |  |
| [CM_ACCESSLISTBPGROUP](../../../source/data-model/cm/cm_accesslistbpgroup.md) | business | in |  |  |
| [CM_ACCESSLISTROLE](../../../source/data-model/cm/cm_accesslistrole.md) | business | in |  |  |
| [CM_ACCESSMEDIA](../../../source/data-model/cm/cm_accessmedia.md) | business | in |  |  |
| [CM_ACCESSNEWSCHANNEL](../../../source/data-model/cm/cm_accessnewschannel.md) | business | in |  |  |
| [CM_ACCESSPROFILE](../../../source/data-model/cm/cm_accessprofile.md) | business | in |  |  |
| [CM_ACCESSSTAGE](../../../source/data-model/cm/cm_accessstage.md) | business | in |  |  |
| [CM_AD](../../../source/data-model/cm/cm_ad.md) | business | in |  |  |
| [CM_AD_CAT](../../../source/data-model/cm/cm_ad_cat.md) | business | in |  |  |
| [CM_BROADCASTSERVER](../../../source/data-model/cm/cm_broadcastserver.md) | business | in |  |  |
| [CM_CHAT](../../../source/data-model/cm/cm_chat.md) | business | in |  |  |
| [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) | business | in |  |  |
| [CM_CHATTYPE](../../../source/data-model/cm/cm_chattype.md) | business | in |  |  |
| [CM_CHATTYPEUPDATE](../../../source/data-model/cm/cm_chattypeupdate.md) | business | in |  |  |
| [CM_CHATUPDATE](../../../source/data-model/cm/cm_chatupdate.md) | business | in |  |  |
| [CM_CONTAINER](../../../source/data-model/cm/cm_container.md) | business | in |  |  |
| [CM_CONTAINERTTABLE](../../../source/data-model/cm/cm_containerttable.md) | business | in |  |  |
| [CM_CONTAINER_ELEMENT](../../../source/data-model/cm/cm_container_element.md) | business | in |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../../source/data-model/cm/cm_container_element_trl.md) | translation | in |  |  |
| [CM_CONTAINER_TRL](../../../source/data-model/cm/cm_container_trl.md) | translation | in |  |  |
| [CM_CONTAINER_URL](../../../source/data-model/cm/cm_container_url.md) | business | in |  |  |
| [CM_CSTAGE](../../../source/data-model/cm/cm_cstage.md) | business | in |  |  |
| [CM_CSTAGETTABLE](../../../source/data-model/cm/cm_cstagettable.md) | business | in |  |  |
| [CM_CSTAGE_ELEMENT](../../../source/data-model/cm/cm_cstage_element.md) | business | in |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../../source/data-model/cm/cm_cstage_element_trl.md) | translation | in |  |  |
| [CM_CSTAGE_TRL](../../../source/data-model/cm/cm_cstage_trl.md) | translation | in |  |  |
| [CM_MEDIA](../../../source/data-model/cm/cm_media.md) | business | in |  |  |
| [CM_MEDIADEPLOY](../../../source/data-model/cm/cm_mediadeploy.md) | business | in |  |  |
| [CM_MEDIA_SERVER](../../../source/data-model/cm/cm_media_server.md) | business | in |  |  |
| [CM_NEWSCHANNEL](../../../source/data-model/cm/cm_newschannel.md) | business | in |  |  |
| [CM_NEWSITEM](../../../source/data-model/cm/cm_newsitem.md) | business | in |  |  |
| [CM_TEMPLATE](../../../source/data-model/cm/cm_template.md) | business | in |  |  |
| [CM_TEMPLATETABLE](../../../source/data-model/cm/cm_templatetable.md) | business | in |  |  |
| [CM_TEMPLATE_AD_CAT](../../../source/data-model/cm/cm_template_ad_cat.md) | business | in |  |  |
| `CM_WEBACCESSLOG` | log | out |  |  |
| [CM_WEBPROJECT](../../../source/data-model/cm/cm_webproject.md) | business | in |  |  |
| [CM_WEBPROJECT_DOMAIN](../../../source/data-model/cm/cm_webproject_domain.md) | business | in |  |  |
| [CM_WIKITOKEN](../../../source/data-model/cm/cm_wikitoken.md) | business | in |  |  |
