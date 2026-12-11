---
title: "Data dictionary — K"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 1.bfbf0e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Data dictionary — K

Every column of area **K**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `k_category_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `name` | character varying(60) | no | text |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `description` | character varying(255) | yes | text |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `k_category_uu` | character varying(36) | yes | text |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `k_categoryvalue_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `name` | character varying(60) | no | text |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `description` | character varying(255) | yes | text |  |  |  |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `k_category_id` | numeric(10,0) | no | identifier |  |  | → [K_CATEGORY](../../source/data-model/k/k_category.md) |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `k_categoryvalue_uu` | character varying(36) | yes | text |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `k_comment_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `k_entry_id` | numeric(10,0) | no | identifier |  |  | → [K_ENTRY](../../source/data-model/k/k_entry.md) |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `rating` | numeric(10,0) | no | number |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `ispublic` | character(1) | no | text |  |  | check `ispublic = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `ad_session_id` | numeric(10,0) | yes | identifier |  |  | → [AD_SESSION](../../source/data-model/ad/ad_session.md) |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `textmsg` | character varying(2000) | no | text |  |  |  |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `k_comment_uu` | character varying(36) | yes | text |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `k_entry_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `name` | character varying(60) | no | text |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `k_topic_id` | numeric(10,0) | no | identifier |  |  | → [K_TOPIC](../../source/data-model/k/k_topic.md) |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `rating` | numeric(10,0) | no | number |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `ispublic` | character(1) | no | text |  |  | check `ispublic = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `keywords` | character varying(255) | yes | text |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `k_source_id` | numeric(10,0) | yes | identifier |  |  | → [K_SOURCE](../../source/data-model/k/k_source.md) |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `descriptionurl` | character varying(120) | yes | text |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `validto` | timestamp without time zone | yes | timestamp |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `ad_session_id` | numeric(10,0) | yes | identifier |  |  | → [AD_SESSION](../../source/data-model/ad/ad_session.md) |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `textmsg` | character varying(2000) | no | text |  |  |  |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `k_entry_uu` | character varying(36) | yes | text |  |  |  |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `k_category_id` | numeric(10,0) | no | identifier |  |  | → [K_CATEGORY](../../source/data-model/k/k_category.md) |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `k_entry_id` | numeric(10,0) | no | identifier |  |  | → [K_ENTRY](../../source/data-model/k/k_entry.md) |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `k_categoryvalue_id` | numeric(10,0) | no | identifier |  |  | → [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `k_entrycategory_uu` | character varying(36) | yes | text |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `k_entry_id` | numeric(10,0) | no | identifier |  |  | → [K_ENTRY](../../source/data-model/k/k_entry.md) |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `k_entryrelated_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `name` | character varying(60) | yes | text |  |  |  |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `k_entryrelated_uu` | character varying(36) | yes | text |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `k_index_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_INDEX](../../source/data-model/k/k_index.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `keyword` | character varying(255) | no | text |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `excerpt` | character varying(2000) | yes | text |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `ad_table_id` | numeric(10,0) | no | identifier |  |  | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [K_INDEX](../../source/data-model/k/k_index.md) | `record_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `sourceupdated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_INDEX](../../source/data-model/k/k_index.md) | `cm_webproject_id` | numeric(10,0) | yes | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [K_INDEX](../../source/data-model/k/k_index.md) | `r_requesttype_id` | numeric(10,0) | yes | identifier |  |  | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [K_INDEX](../../source/data-model/k/k_index.md) | `c_doctype_id` | numeric(10,0) | yes | identifier |  |  | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [K_INDEX](../../source/data-model/k/k_index.md) | `k_index_uu` | character varying(36) | yes | text |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `k_indexstop_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `keyword` | character varying(255) | no | text |  |  |  |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `ismanual` | character(1) | no | text |  |  | check `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `cm_webproject_id` | numeric(10,0) | yes | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `r_requesttype_id` | numeric(10,0) | yes | identifier |  |  | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `c_doctype_id` | numeric(10,0) | yes | identifier |  |  | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `k_indexstop_uu` | character varying(36) | yes | text |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `k_source_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `name` | character varying(60) | no | text |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `descriptionurl` | character varying(120) | yes | text |  |  |  |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `k_source_uu` | character varying(36) | yes | text |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `k_synonym_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `name` | character varying(60) | no | text |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `synonymname` | character varying(60) | no | text |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `k_synonym_uu` | character varying(36) | yes | text |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `k_topic_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `name` | character varying(60) | no | text |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `description` | character varying(255) | yes | text |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `k_type_id` | numeric(10,0) | no | identifier |  |  | → [K_TYPE](../../source/data-model/k/k_type.md) |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `ispublic` | character(1) | no | text |  |  | check `ispublic = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `ispublicwrite` | character(1) | no | text |  |  |  |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `k_topic_uu` | character varying(36) | yes | text |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `k_type_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_TYPE](../../source/data-model/k/k_type.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `name` | character varying(60) | no | text |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `description` | character varying(255) | yes | text |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `ispublic` | character(1) | no | text |  |  | check `ispublic = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [K_TYPE](../../source/data-model/k/k_type.md) | `ispublicwrite` | character(1) | no | text |  |  |  |
| [K_TYPE](../../source/data-model/k/k_type.md) | `k_type_uu` | character varying(36) | yes | text |  |  |  |
