---
title: "Data dictionary — W"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 1.bb7c82
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Data dictionary — W

Every column of area **W**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `w_advertisement_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `isactive` | character(1) | no | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `name` | character varying(60) | no | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `description` | character varying(255) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `isselfservice` | character(1) | no | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `c_bpartner_id` | numeric(10,0) | no | identifier |  |  | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `ad_user_id` | numeric(10,0) | yes | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `w_clickcount_id` | numeric(10,0) | yes | identifier |  |  | → [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `w_countercount_id` | numeric(10,0) | yes | identifier |  |  | → [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `validfrom` | timestamp without time zone | yes | timestamp |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `validto` | timestamp without time zone | yes | timestamp |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `imageurl` | character varying(120) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `adtext` | character varying(2000) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `webparam1` | character varying(2000) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `webparam2` | character varying(2000) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `webparam3` | character varying(2000) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `webparam4` | character varying(2000) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `publishstatus` | character(1) | no | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `version` | numeric(10,0) | yes | number |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `processing` | character(1) | yes | text |  |  |  |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `w_advertisement_uu` | character varying(36) | yes | text |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `w_basket_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `session_id` | character varying(60) | no | text |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `email` | character varying(60) | yes | text |  |  |  |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier |  |  | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `m_pricelist_id` | numeric(10,0) | yes | identifier |  |  | → [M_PRICELIST](../../source/data-model/m/m_pricelist.md) |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `ad_user_id` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `w_basket_uu` | character varying(36) | yes | text |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `w_basketline_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `w_basket_id` | numeric(10,0) | no | identifier |  |  | → [W_BASKET](../../source/data-model/w/w_basket.md) |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `line` | numeric(10,0) | no | number |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `qty` | numeric | no | quantity |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `price` | numeric | no | amount |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `product` | character varying(40) | no | text |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `description` | character varying(255) | no | text |  |  |  |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `m_product_id` | numeric(10,0) | yes | identifier |  |  | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `w_basketline_uu` | character varying(36) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `w_click_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_CLICK](../../source/data-model/w/w_click.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `targeturl` | character varying(120) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `referrer` | character varying(120) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `remote_host` | character varying(120) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `remote_addr` | character varying(60) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `useragent` | character varying(255) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `acceptlanguage` | character varying(60) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `processed` | character(1) | no | text |  |  | check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_CLICK](../../source/data-model/w/w_click.md) | `w_clickcount_id` | numeric(10,0) | yes | identifier |  |  | → [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) |
| [W_CLICK](../../source/data-model/w/w_click.md) | `ad_user_id` | numeric(10,0) | yes | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [W_CLICK](../../source/data-model/w/w_click.md) | `email` | character varying(60) | yes | text |  |  |  |
| [W_CLICK](../../source/data-model/w/w_click.md) | `w_click_uu` | character varying(36) | yes | text |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `w_clickcount_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `name` | character varying(60) | no | text |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `description` | character varying(255) | yes | text |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `targeturl` | character varying(120) | no | text |  |  |  |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier |  |  | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `w_clickcount_uu` | character varying(36) | yes | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `w_counter_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `pageurl` | character varying(120) | no | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `referrer` | character varying(120) | yes | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `remote_host` | character varying(120) | yes | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `remote_addr` | character varying(60) | yes | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `useragent` | character varying(255) | yes | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `acceptlanguage` | character varying(60) | yes | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `processed` | character(1) | no | text |  |  | check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `w_countercount_id` | numeric(10,0) | yes | identifier |  |  | → [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `ad_user_id` | numeric(10,0) | yes | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `email` | character varying(60) | yes | text |  |  |  |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `w_counter_uu` | character varying(36) | yes | text |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `w_countercount_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `name` | character varying(60) | no | text |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `description` | character varying(255) | yes | text |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `pageurl` | character varying(120) | no | text |  |  |  |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier |  |  | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `w_countercount_uu` | character varying(36) | yes | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `w_mailmsg_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `name` | character varying(60) | no | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `description` | character varying(255) | yes | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `w_store_id` | numeric(10,0) | no | identifier |  |  | → [W_STORE](../../source/data-model/w/w_store.md) |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `mailmsgtype` | character(2) | no | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `subject` | character varying(255) | no | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `message` | character varying(2000) | no | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `message2` | character varying(2000) | yes | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `message3` | character varying(2000) | yes | text |  |  |  |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `w_mailmsg_uu` | character varying(36) | yes | text |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `w_mailmsg_id` | numeric(10,0) | no | identifier |  |  | → [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `subject` | character varying(255) | no | text |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `message` | character varying(2000) | no | text |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `message2` | character varying(2000) | yes | text |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `message3` | character varying(2000) | yes | text |  |  |  |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `w_mailmsg_trl_uu` | character varying(36) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `w_store_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [W_STORE](../../source/data-model/w/w_store.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `name` | character varying(60) | no | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `description` | character varying(255) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `wstoreemail` | character varying(60) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `wstoreuser` | character varying(60) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `wstoreuserpw` | character varying(20) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `webinfo` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `webparam1` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `webparam2` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `webparam3` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `webparam4` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `webparam5` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `webparam6` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenuassets` | character(1) | no | text |  |  | check `ismenuassets = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenuorders` | character(1) | no | text |  |  | check `ismenuorders = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenuinvoices` | character(1) | no | text |  |  | check `ismenuinvoices = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenushipments` | character(1) | no | text |  |  | check `ismenushipments = 'Y'::bpchar OR ismenushipments = 'N'::bpchar` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenupayments` | character(1) | no | text |  |  | check `ismenupayments = 'Y'::bpchar OR ismenupayments = 'N'::bpchar` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenurfqs` | character(1) | no | text |  |  | check `ismenurfqs = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenurequests` | character(1) | no | text |  |  | check `ismenurequests = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenuinterests` | character(1) | no | text |  |  | check `ismenuinterests = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenuregistrations` | character(1) | no | text |  |  | check `ismenuregistrations = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `ismenucontact` | character(1) | no | text |  |  | check `ismenucontact = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE](../../source/data-model/w/w_store.md) | `emailheader` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `emailfooter` | character varying(2000) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `salesrep_id` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [W_STORE](../../source/data-model/w/w_store.md) | `m_warehouse_id` | numeric(10,0) | no | identifier |  |  | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [W_STORE](../../source/data-model/w/w_store.md) | `m_pricelist_id` | numeric(10,0) | no | identifier |  |  | → [M_PRICELIST](../../source/data-model/m/m_pricelist.md) |
| [W_STORE](../../source/data-model/w/w_store.md) | `webcontext` | character varying(20) | no | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `weborderemail` | character varying(60) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `c_paymentterm_id` | numeric(10,0) | yes | identifier |  |  | → [C_PAYMENTTERM](../../source/data-model/c/c_paymentterm.md) |
| [W_STORE](../../source/data-model/w/w_store.md) | `isdefault` | character(1) | no | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `url` | character varying(120) | no | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `stylesheet` | character varying(60) | yes | text |  |  |  |
| [W_STORE](../../source/data-model/w/w_store.md) | `w_store_uu` | character varying(36) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `w_store_id` | numeric(10,0) | no | identifier |  |  | → [W_STORE](../../source/data-model/w/w_store.md) |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `webinfo` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `webparam1` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `webparam2` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `webparam3` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `webparam4` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `webparam5` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `webparam6` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `emailheader` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `emailfooter` | character varying(2000) | yes | text |  |  |  |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `w_store_trl_uu` | character varying(36) | yes | text |  |  |  |
