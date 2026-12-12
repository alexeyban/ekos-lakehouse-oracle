---
title: "Logical model — W"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.f04bc4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — W

Entities of area **W** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  W_ADVERTISEMENT {
    identifier w_advertisement_id PK
    text help
    text isselfservice
    identifier c_bpartner_id FK
    identifier ad_user_id FK
    identifier w_clickcount_id FK
    identifier w_countercount_id FK
    timestamp validfrom
    timestamp validto
    text imageurl
    text adtext
    text webparam1
    text webparam2
    text webparam3
    text webparam4
    text publishstatus
    number version
    text processing
    text w_advertisement_uu
  }
  W_BASKET {
    identifier w_basket_id PK
    text session_id
    text email
    identifier c_bpartner_id FK
    identifier m_pricelist_id FK
    identifier ad_user_id FK
    text w_basket_uu
  }
  W_BASKETLINE {
    identifier w_basketline_id PK
    identifier w_basket_id FK
    number line
    quantity qty
    amount price
    text product
    identifier m_product_id FK
    text w_basketline_uu
  }
  W_CLICK {
    identifier w_click_id PK
    text targeturl
    text referrer
    text remote_host
    text remote_addr
    text useragent
    text acceptlanguage
    text processed
    identifier w_clickcount_id FK
    identifier ad_user_id FK
    text email
    text w_click_uu
  }
  W_CLICKCOUNT {
    identifier w_clickcount_id PK
    text targeturl
    identifier c_bpartner_id FK
    text w_clickcount_uu
  }
  W_COUNTER {
    identifier w_counter_id PK
    text pageurl
    text referrer
    text remote_host
    text remote_addr
    text useragent
    text acceptlanguage
    text processed
    identifier w_countercount_id FK
    identifier ad_user_id FK
    text email
    text w_counter_uu
  }
  W_COUNTERCOUNT {
    identifier w_countercount_id PK
    text pageurl
    identifier c_bpartner_id FK
    text w_countercount_uu
  }
  W_MAILMSG {
    identifier w_mailmsg_id PK
    identifier w_store_id FK
    text mailmsgtype
    text subject
    text message
    text message2
    text message3
    text w_mailmsg_uu
  }
  W_MAILMSG_TRL {
    identifier w_mailmsg_id PK, FK
    identifier ad_language PK, FK
    text istranslated
    text subject
    text message
    text message2
    text message3
    text w_mailmsg_trl_uu
  }
  W_STORE {
    identifier w_store_id PK
    text help
    text wstoreemail
    text wstoreuser
    text wstoreuserpw
    text webinfo
    text webparam1
    text webparam2
    text webparam3
    text webparam4
    text webparam5
    text webparam6
    text ismenuassets
    text ismenuorders
    text ismenuinvoices
    text ismenushipments
    text ismenupayments
    text ismenurfqs
    text ismenurequests
    text ismenuinterests
    text ismenuregistrations
    text ismenucontact
    text emailheader
    text emailfooter
    identifier salesrep_id FK
    identifier m_warehouse_id FK
    identifier m_pricelist_id FK
    text webcontext
    text weborderemail
    identifier c_paymentterm_id FK
    text isdefault
    text url
    text stylesheet
    text w_store_uu
  }
  W_STORE_TRL {
    identifier w_store_id PK, FK
    identifier ad_language PK, FK
    text istranslated
    text webinfo
    text webparam1
    text webparam2
    text webparam3
    text webparam4
    text webparam5
    text webparam6
    text emailheader
    text emailfooter
    text w_store_trl_uu
  }
  W_CLICKCOUNT |o--o{ W_ADVERTISEMENT : "W_CLICKCOUNT_ID"
  W_COUNTERCOUNT |o--o{ W_ADVERTISEMENT : "W_COUNTERCOUNT_ID"
  W_BASKET ||--o{ W_BASKETLINE : "W_BASKET_ID"
  W_CLICKCOUNT |o--o{ W_CLICK : "W_CLICKCOUNT_ID"
  W_COUNTERCOUNT |o--o{ W_COUNTER : "W_COUNTERCOUNT_ID"
  W_STORE ||--o{ W_MAILMSG : "W_STORE_ID"
  W_MAILMSG ||--o{ W_MAILMSG_TRL : "W_MAILMSG_ID"
  W_STORE ||--o{ W_STORE_TRL : "W_STORE_ID"
```
