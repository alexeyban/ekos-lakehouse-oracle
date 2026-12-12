---
title: "Logical model — CM"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.bd1894
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — CM

Entities of area **CM** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  CM_ACCESSCONTAINER {
    identifier cm_accessprofile_id PK, FK
    identifier cm_container_id PK, FK
    text cm_accesscontainer_uu
  }
  CM_ACCESSLISTBPGROUP {
    identifier cm_accessprofile_id PK, FK
    identifier c_bp_group_id PK, FK
    text cm_accesslistbpgroup_uu
  }
  CM_ACCESSLISTROLE {
    identifier cm_accessprofile_id PK, FK
    identifier ad_role_id PK, FK
    text cm_accesslistrole_uu
  }
  CM_ACCESSMEDIA {
    identifier cm_media_id PK, FK
    identifier cm_accessprofile_id PK, FK
    text cm_accessmedia_uu
  }
  CM_ACCESSNEWSCHANNEL {
    identifier cm_accessprofile_id PK, FK
    identifier cm_newschannel_id PK, FK
    text cm_accessnewschannel_uu
  }
  CM_ACCESSPROFILE {
    identifier cm_accessprofile_id PK
    text help
    text isexclude
    text cm_accessprofile_uu
  }
  CM_ACCESSSTAGE {
    identifier cm_accessprofile_id PK, FK
    identifier cm_cstage_id PK, FK
    text cm_accessstage_uu
  }
  CM_AD {
    identifier cm_ad_id PK
    text help
    identifier cm_ad_cat_id FK
    identifier cm_media_id FK
    text targeturl
    text target_frame
    number actualclick
    number maxclick
    number actualimpression
    number maximpression
    number startimpression
    timestamp startdate
    timestamp enddate
    text contenthtml
    text isadflag
    text islogged
    text cm_ad_uu
  }
  CM_AD_CAT {
    identifier cm_ad_cat_id PK
    identifier cm_webproject_id FK
    text help
    text cm_ad_cat_uu
  }
  CM_BROADCASTSERVER {
    identifier cm_broadcastserver_id PK
    text help
    text ip_address
    timestamp lastsynchronized
    identifier cm_webproject_id FK
    text cm_broadcastserver_uu
  }
  CM_CHAT {
    identifier cm_chat_id PK "Chat"
    identifier ad_table_id FK "Table"
    identifier record_id "Record ID"
    code confidentialtype "Confidentiality"
    identifier cm_chattype_id FK "Chat Type"
    code moderationtype "Moderation Type"
    text cm_chat_uu "CM_Chat_UU"
    text record_uu "Record UUID"
  }
  CM_CHATENTRY {
    identifier cm_chatentry_id PK "Chat Entry"
    identifier cm_chat_id FK "Chat"
    code confidentialtype "Confidentiality"
    text characterdata "Character Data"
    identifier cm_chatentryparent_id "Chat Entry Parent"
    identifier cm_chatentrygrandparent_id FK "Chat Entry Grandparent"
    code chatentrytype "Chat Entry Type"
    code moderatorstatus "Moderation Status"
    text subject "Subject"
    identifier ad_user_id FK "User/Contact"
    text cm_chatentry_uu "CM_ChatEntry_UU"
  }
  CM_CHATTYPE {
    identifier cm_chattype_id PK "Chat Type"
    identifier ad_table_id FK "Table"
    code moderationtype "Moderation Type"
    text cm_chattype_uu "CM_ChatType_UU"
  }
  CM_CHATTYPEUPDATE {
    identifier cm_chattype_id PK, FK "Chat Type"
    identifier ad_user_id PK, FK "User/Contact"
    flag isselfservice "Self-Service"
    text cm_chattypeupdate_uu "CM_ChatTypeUpdate_UU"
  }
  CM_CHATUPDATE {
    identifier cm_chat_id PK, FK "Chat"
    identifier ad_user_id PK, FK "User/Contact"
    flag isselfservice "Self-Service"
    text cm_chatupdate_uu "CM_ChatUpdate_UU"
  }
  CM_CONTAINER {
    identifier cm_container_id PK
    text help
    identifier cm_webproject_id FK
    identifier cm_template_id FK
    text title
    text notice
    text containertype
    text containerlinkurl
    text relativeurl
    number priority
    text isindexed
    text issecure
    text meta_robotstag
    text meta_author
    text meta_copyright
    text meta_content
    text meta_description
    text meta_keywords
    text meta_publisher
    text structurexml
    text containerxml
    identifier cm_containerlink_id FK
    text issummary
    text meta_language
    text isvalid
    text cm_container_uu
  }
  CM_CONTAINERTTABLE {
    identifier cm_containerttable_id PK
    identifier cm_container_id FK
    identifier cm_templatetable_id FK
    identifier record_id
    text whereclause
    text otherclause
    text cm_containerttable_uu
  }
  CM_CONTAINER_ELEMENT {
    identifier cm_container_element_id PK
    text help
    identifier cm_container_id FK
    text contenthtml
    text isvalid
    text cm_container_element_uu
  }
  CM_CSTAGE {
    identifier cm_cstage_id PK
    text help
    identifier cm_webproject_id FK
    identifier cm_template_id FK
    text title
    text notice
    text containertype
    text containerlinkurl
    text relativeurl
    number priority
    text isindexed
    text issecure
    text meta_robotstag
    text meta_author
    text meta_copyright
    text meta_content
    text meta_description
    text meta_keywords
    text meta_publisher
    text structurexml
    text containerxml
    identifier cm_cstagelink_id FK
    text ismodified
    text processing
    text issummary
    text meta_language
    text isvalid
    text cm_cstage_uu
  }
  CM_CSTAGETTABLE {
    identifier cm_cstagettable_id PK
    identifier cm_cstage_id FK
    identifier cm_templatetable_id FK
    identifier record_id
    text whereclause
    text otherclause
    text cm_cstagettable_uu
  }
  CM_CSTAGE_ELEMENT {
    identifier cm_cstage_element_id PK
    text help
    identifier cm_cstage_id FK
    text contenthtml
    text isvalid
    text cm_cstage_element_uu
  }
  CM_MEDIA {
    identifier cm_media_id PK
    text mediatype
    text help
    text issummary
    identifier cm_webproject_id FK
    identifier ad_image_id FK
    text contenttext
    text directdeploy
    text cm_media_uu
  }
  CM_MEDIADEPLOY {
    identifier cm_mediadeploy_id PK
    identifier cm_media_server_id FK
    identifier cm_media_id FK
    text isdeployed
    timestamp lastsynchronized
    text cm_mediadeploy_uu
  }
  CM_MEDIA_SERVER {
    identifier cm_media_server_id PK
    text help
    identifier cm_webproject_id FK
    text ispassive
    text url
    text ip_address
    text username
    text password
    text folder
    text cm_media_server_uu
  }
  CM_NEWSCHANNEL {
    identifier cm_newschannel_id PK
    text help
    identifier ad_language FK
    identifier cm_webproject_id FK
    text link
    text cm_newschannel_uu
  }
  CM_TEMPLATE {
    identifier cm_template_id PK
    text help
    identifier cm_webproject_id FK
    text value
    text isinclude
    text isusead
    text isnews
    text elements
    text templatexst
    text issummary
    text isvalid
    text processing
    text cm_template_uu
  }
  CM_TEMPLATETABLE {
    identifier cm_templatetable_id PK
    identifier cm_template_id FK
    identifier ad_table_id FK
    text whereclause
    text otherclause
    text cm_templatetable_uu
  }
  CM_TEMPLATE_AD_CAT {
    identifier cm_ad_cat_id PK, FK
    identifier cm_template_id PK, FK
    text cm_template_ad_cat_uu
  }
  CM_WEBPROJECT {
    identifier cm_webproject_id PK
    text help
    text meta_copyright
    text meta_publisher
    text meta_robotstag
    text meta_author
    text meta_content
    identifier ad_treecmc_id FK
    identifier ad_treecms_id
    identifier ad_treecmm_id
    identifier ad_treecmt_id
    text cm_webproject_uu
  }
  CM_WEBPROJECT_DOMAIN {
    identifier cm_webproject_domain_id PK
    text help
    identifier cm_webproject_id FK
    identifier cm_container_id FK
    text fqdn
    text cm_webproject_domain_uu
  }
  CM_ACCESSPROFILE ||--o{ CM_ACCESSCONTAINER : "CM_ACCESSPROFILE_ID"
  CM_CONTAINER ||--o{ CM_ACCESSCONTAINER : "CM_CONTAINER_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTBPGROUP : "CM_ACCESSPROFILE_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTROLE : "CM_ACCESSPROFILE_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSMEDIA : "CM_ACCESSPROFILE_ID"
  CM_MEDIA ||--o{ CM_ACCESSMEDIA : "CM_MEDIA_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSNEWSCHANNEL : "CM_ACCESSPROFILE_ID"
  CM_NEWSCHANNEL ||--o{ CM_ACCESSNEWSCHANNEL : "CM_NEWSCHANNEL_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSSTAGE : "CM_ACCESSPROFILE_ID"
  CM_CSTAGE ||--o{ CM_ACCESSSTAGE : "CM_CSTAGE_ID"
  CM_AD_CAT ||--o{ CM_AD : "CM_AD_CAT_ID"
  CM_MEDIA ||--o{ CM_AD : "CM_MEDIA_ID"
  CM_WEBPROJECT ||--o{ CM_AD_CAT : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT |o--o{ CM_BROADCASTSERVER : "CM_WEBPROJECT_ID"
  CM_CHATTYPE |o--o{ CM_CHAT : "Chat Type"
  CM_CHAT ||--o{ CM_CHATENTRY : "Chat"
  CM_CHATENTRY |o--o{ CM_CHATENTRY : "Chat Entry Grandparent"
  CM_CHATTYPE ||--o{ CM_CHATTYPEUPDATE : "Chat Type"
  CM_CHAT ||--o{ CM_CHATUPDATE : "Chat"
  CM_CONTAINER |o--o{ CM_CONTAINER : "CM_CONTAINERLINK_ID"
  CM_TEMPLATE |o--o{ CM_CONTAINER : "CM_TEMPLATE_ID"
  CM_WEBPROJECT ||--o{ CM_CONTAINER : "CM_WEBPROJECT_ID"
  CM_CONTAINER ||--o{ CM_CONTAINERTTABLE : "CM_CONTAINER_ID"
  CM_TEMPLATETABLE ||--o{ CM_CONTAINERTTABLE : "CM_TEMPLATETABLE_ID"
  CM_CONTAINER ||--o{ CM_CONTAINER_ELEMENT : "CM_CONTAINER_ID"
  CM_CSTAGE |o--o{ CM_CSTAGE : "CM_CSTAGELINK_ID"
  CM_TEMPLATE |o--o{ CM_CSTAGE : "CM_TEMPLATE_ID"
  CM_WEBPROJECT ||--o{ CM_CSTAGE : "CM_WEBPROJECT_ID"
  CM_CSTAGE ||--o{ CM_CSTAGETTABLE : "CM_CSTAGE_ID"
  CM_TEMPLATETABLE ||--o{ CM_CSTAGETTABLE : "CM_TEMPLATETABLE_ID"
  CM_CSTAGE ||--o{ CM_CSTAGE_ELEMENT : "CM_CSTAGE_ID"
  CM_WEBPROJECT ||--o{ CM_MEDIA : "CM_WEBPROJECT_ID"
  CM_MEDIA ||--o{ CM_MEDIADEPLOY : "CM_MEDIA_ID"
  CM_MEDIA_SERVER ||--o{ CM_MEDIADEPLOY : "CM_MEDIA_SERVER_ID"
  CM_WEBPROJECT ||--o{ CM_MEDIA_SERVER : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_NEWSCHANNEL : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT |o--o{ CM_TEMPLATE : "CM_WEBPROJECT_ID"
  CM_TEMPLATE ||--o{ CM_TEMPLATETABLE : "CM_TEMPLATE_ID"
  CM_AD_CAT ||--o{ CM_TEMPLATE_AD_CAT : "CM_AD_CAT_ID"
  CM_TEMPLATE ||--o{ CM_TEMPLATE_AD_CAT : "CM_TEMPLATE_ID"
  CM_CONTAINER |o--o{ CM_WEBPROJECT_DOMAIN : "CM_CONTAINER_ID"
  CM_WEBPROJECT ||--o{ CM_WEBPROJECT_DOMAIN : "CM_WEBPROJECT_ID"
```

7 more table(s) of this area are not drawn (the best connected are): [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md), [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md), [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md), [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md), [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md), [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md), [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md).

**Coded columns** (their values and meanings are on the table page): [CM_CHAT.confidentialtype](../../source/data-model/cm/cm_chat.md#codes), [CM_CHAT.moderationtype](../../source/data-model/cm/cm_chat.md#codes), [CM_CHATENTRY.confidentialtype](../../source/data-model/cm/cm_chatentry.md#codes), [CM_CHATENTRY.chatentrytype](../../source/data-model/cm/cm_chatentry.md#codes), [CM_CHATENTRY.moderatorstatus](../../source/data-model/cm/cm_chatentry.md#codes), [CM_CHATTYPE.moderationtype](../../source/data-model/cm/cm_chattype.md#codes).
