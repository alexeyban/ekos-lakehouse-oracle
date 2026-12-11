---
title: "Data dictionary — B"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 1.717920
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Data dictionary — B

Every column of area **B**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [B_BID](../../source/data-model/b/b_bid.md) | `b_bid_id` | numeric(10,0) | no | identifier | Bid | Bid for a Topic |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_BID](../../source/data-model/b/b_bid.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `b_topic_id` | numeric(10,0) | no | identifier | Topic | Auction Topic | → [B_TOPIC](../../source/data-model/b/b_topic.md) |
| [B_BID](../../source/data-model/b/b_bid.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [B_BID](../../source/data-model/b/b_bid.md) | `iswillingtocommit` | character(1) | no | flag | Willing to commit | Willing to commit | `Y`, `N`<br>check `iswillingtocommit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_BID](../../source/data-model/b/b_bid.md) | `b_buyerfunds_id` | numeric(10,0) | no | identifier | Buyer Funds | Buyer Funds for Bids on Topics | → [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) |
| [B_BID](../../source/data-model/b/b_bid.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `privatenote` | character varying(2000) | yes | text | Private Note | Private Note - not visible to the other parties |  |
| [B_BID](../../source/data-model/b/b_bid.md) | `b_bid_uu` | character varying(36) | yes | text | B_Bid_UU | B_Bid_UU |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `b_topic_id` | numeric(10,0) | no | identifier | Topic | Auction Topic | → [B_TOPIC](../../source/data-model/b/b_topic.md) |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `b_bidcomment_id` | numeric(10,0) | no | identifier | Bid Comment | Make a comment to a Bid Topic |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `textmsg` | character varying(2000) | no | text | Text Message | Text Message |  |
| [B_BIDCOMMENT](../../source/data-model/b/b_bidcomment.md) | `b_bidcomment_uu` | character varying(36) | yes | text | B_BidComment_UU | B_BidComment_UU |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `validto` | timestamp without time zone | no | timestamp | Valid to | Valid to including this date (last day) |  |
| [B_BUYER](../../source/data-model/b/b_buyer.md) | `b_buyer_uu` | character varying(36) | yes | text | B_Buyer_UU | B_Buyer_UU |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `b_buyerfunds_id` | numeric(10,0) | no | identifier | Buyer Funds | Buyer Funds for Bids on Topics |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `c_order_id` | numeric(10,0) | yes | identifier | Order | Order | → [C_ORDER](../../source/data-model/c/c_order.md) |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `c_payment_id` | numeric(10,0) | yes | identifier | Payment | Payment identifier | → [C_PAYMENT](../../source/data-model/c/c_payment.md) |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `committedamt` | numeric | no | amount | Committed Amount | The (legal) commitment amount |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `noncommittedamt` | numeric | no | amount | Not Committed Amount | Amount not committed yet |  |
| [B_BUYERFUNDS](../../source/data-model/b/b_buyerfunds.md) | `b_buyerfunds_uu` | character varying(36) | yes | text | B_BuyerFunds_UU | B_BuyerFunds_UU |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `b_offer_id` | numeric(10,0) | no | identifier | Offer | Offer for a Topic |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `b_topic_id` | numeric(10,0) | no | identifier | Topic | Auction Topic | → [B_TOPIC](../../source/data-model/b/b_topic.md) |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `iswillingtocommit` | character(1) | no | flag | Willing to commit | Willing to commit | `Y`, `N`<br>check `iswillingtocommit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `b_sellerfunds_id` | numeric(10,0) | no | identifier | Seller Funds | Seller Funds from Offers on Topics | → [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `privatenote` | character varying(2000) | yes | text | Private Note | Private Note - not visible to the other parties |  |
| [B_OFFER](../../source/data-model/b/b_offer.md) | `b_offer_uu` | character varying(36) | yes | text | B_Offer_UU | B_Offer_UU |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `validto` | timestamp without time zone | no | timestamp | Valid to | Valid to including this date (last day) |  |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `isinternal` | character(1) | no | flag | Internal | Internal Organization | `Y`, `N`<br>check `isinternal = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_SELLER](../../source/data-model/b/b_seller.md) | `b_seller_uu` | character varying(36) | yes | text | B_Seller_UU | B_Seller_UU |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `b_sellerfunds_id` | numeric(10,0) | no | identifier | Seller Funds | Seller Funds from Offers on Topics |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `c_order_id` | numeric(10,0) | yes | identifier | Order | Order | → [C_ORDER](../../source/data-model/c/c_order.md) |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `c_payment_id` | numeric(10,0) | yes | identifier | Payment | Payment identifier | → [C_PAYMENT](../../source/data-model/c/c_payment.md) |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `committedamt` | numeric | no | amount | Committed Amount | The (legal) commitment amount |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `noncommittedamt` | numeric | no | amount | Not Committed Amount | Amount not committed yet |  |
| [B_SELLERFUNDS](../../source/data-model/b/b_sellerfunds.md) | `b_sellerfunds_uu` | character varying(36) | yes | text | B_SellerFunds_UU | B_SellerFunds_UU |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `b_topic_id` | numeric(10,0) | no | identifier | Topic | Auction Topic |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `documentno` | character varying(30) | no | text | Document No | Document sequence number of the document |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `topicstatus` | character(2) | no | text | Topic Status | Topic Status |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `topicaction` | character(2) | no | text | Topic Action | Topic Action |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `ispublished` | character(1) | no | flag | Published | The Topic is published and can be viewed | `Y`, `N`<br>check `ispublished = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `textdetails` | text | yes | text | Details | Details |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `b_topictype_id` | numeric(10,0) | no | identifier | Topic Type | Auction Topic Type | → [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `b_topiccategory_id` | numeric(10,0) | no | identifier | Topic Category | Auction Topic Category | → [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `decisiondate` | timestamp without time zone | no | timestamp | Decision date | Decision date |  |
| [B_TOPIC](../../source/data-model/b/b_topic.md) | `b_topic_uu` | character varying(36) | yes | text | B_Topic_UU | B_Topic_UU |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `b_topiccategory_id` | numeric(10,0) | no | identifier | Topic Category | Auction Topic Category |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `b_topictype_id` | numeric(10,0) | no | identifier | Topic Type | Auction Topic Type | → [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) |
| [B_TOPICCATEGORY](../../source/data-model/b/b_topiccategory.md) | `b_topiccategory_uu` | character varying(36) | yes | text | B_TopicCategory_UU | B_TopicCategory_UU |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `b_topictype_id` | numeric(10,0) | no | identifier | Topic Type | Auction Topic Type |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `m_pricelist_id` | numeric(10,0) | no | identifier | Price List | Unique identifier of a Price List | → [M_PRICELIST](../../source/data-model/m/m_pricelist.md) |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `auctiontype` | character(1) | no | text | Auction Type | Auction Type |  |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `m_productmember_id` | numeric(10,0) | no | identifier | Membership | Product used to determine the price of the membership for the topic type | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [B_TOPICTYPE](../../source/data-model/b/b_topictype.md) | `b_topictype_uu` | character varying(36) | yes | text | B_TopicType_UU | B_TopicType_UU |  |
