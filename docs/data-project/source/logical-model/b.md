---
title: "Logical model — B"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 1.aeced8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Logical model — B

Entities of area **B** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  B_BID {
    identifier b_bid_id PK "Bid"
    identifier b_topic_id FK "Topic"
    identifier ad_user_id FK "User/Contact"
    flag iswillingtocommit "Willing to commit"
    identifier b_buyerfunds_id FK "Buyer Funds"
    text textmsg "Text Message"
    text privatenote "Private Note"
    text b_bid_uu "B_Bid_UU"
  }
  B_BIDCOMMENT {
    identifier b_topic_id PK, FK "Topic"
    identifier b_bidcomment_id PK "Bid Comment"
    identifier ad_user_id FK "User/Contact"
    text textmsg "Text Message"
    text b_bidcomment_uu "B_BidComment_UU"
  }
  B_BUYER {
    identifier ad_user_id PK, FK "User/Contact"
    timestamp validto "Valid to"
    text b_buyer_uu "B_Buyer_UU"
  }
  B_BUYERFUNDS {
    identifier b_buyerfunds_id PK "Buyer Funds"
    identifier ad_user_id FK "User/Contact"
    identifier c_order_id FK "Order"
    identifier c_payment_id FK "Payment"
    amount committedamt "Committed Amount"
    amount noncommittedamt "Not Committed Amount"
    text b_buyerfunds_uu "B_BuyerFunds_UU"
  }
  B_OFFER {
    identifier b_offer_id PK "Offer"
    identifier b_topic_id FK "Topic"
    identifier ad_user_id FK "User/Contact"
    flag iswillingtocommit "Willing to commit"
    identifier b_sellerfunds_id FK "Seller Funds"
    text textmsg "Text Message"
    text privatenote "Private Note"
    text b_offer_uu "B_Offer_UU"
  }
  B_SELLER {
    identifier ad_user_id PK, FK "User/Contact"
    timestamp validto "Valid to"
    flag isinternal "Internal"
    text b_seller_uu "B_Seller_UU"
  }
  B_SELLERFUNDS {
    identifier b_sellerfunds_id PK "Seller Funds"
    identifier ad_user_id FK "User/Contact"
    identifier c_order_id FK "Order"
    identifier c_payment_id FK "Payment"
    amount committedamt "Committed Amount"
    amount noncommittedamt "Not Committed Amount"
    text b_sellerfunds_uu "B_SellerFunds_UU"
  }
  B_TOPIC {
    identifier b_topic_id PK "Topic"
    text documentno "Document No"
    text textmsg "Text Message"
    text topicstatus "Topic Status"
    text topicaction "Topic Action"
    flag ispublished "Published"
    text textdetails "Details"
    flag processing "Process Now"
    flag processed "Processed"
    identifier b_topictype_id FK "Topic Type"
    identifier b_topiccategory_id FK "Topic Category"
    timestamp decisiondate "Decision date"
    text b_topic_uu "B_Topic_UU"
  }
  B_TOPICCATEGORY {
    identifier b_topiccategory_id PK "Topic Category"
    identifier b_topictype_id FK "Topic Type"
    text b_topiccategory_uu "B_TopicCategory_UU"
  }
  B_TOPICTYPE {
    identifier b_topictype_id PK "Topic Type"
    text help "Comment/Help"
    identifier m_pricelist_id FK "Price List"
    identifier m_product_id FK "Product"
    text auctiontype "Auction Type"
    identifier m_productmember_id "Membership"
    text b_topictype_uu "B_TopicType_UU"
  }
  B_BUYER ||--o{ B_BID : "User/Contact"
  B_BUYERFUNDS ||--o{ B_BID : "Buyer Funds"
  B_TOPIC ||--o{ B_BID : "Topic"
  B_TOPIC ||--o{ B_BIDCOMMENT : "Topic"
  B_BUYER ||--o{ B_BUYERFUNDS : "User/Contact"
  B_SELLER ||--o{ B_OFFER : "User/Contact"
  B_SELLERFUNDS ||--o{ B_OFFER : "Seller Funds"
  B_TOPIC ||--o{ B_OFFER : "Topic"
  B_SELLER ||--o{ B_SELLERFUNDS : "User/Contact"
  B_TOPICCATEGORY ||--o{ B_TOPIC : "Topic Category"
  B_TOPICTYPE ||--o{ B_TOPIC : "Topic Type"
  B_TOPICTYPE ||--o{ B_TOPICCATEGORY : "Topic Type"
```
