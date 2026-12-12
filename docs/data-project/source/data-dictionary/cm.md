---
title: "Data dictionary — CM"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.d6eeba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — CM

Every column of area **CM**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `cm_accessprofile_id` | numeric(10,0) | no | identifier |  |  | → [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `cm_container_id` | numeric(10,0) | no | identifier |  |  | → [CM_CONTAINER](../../source/data-model/cm/cm_container.md) |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `cm_accesscontainer_uu` | character varying(36) | yes | text |  |  |  |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `cm_accessprofile_id` | numeric(10,0) | no | identifier |  |  | → [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `c_bp_group_id` | numeric(10,0) | no | identifier |  |  | → [C_BP_GROUP](../../source/data-model/c/c_bp_group.md) |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `cm_accesslistbpgroup_uu` | character varying(36) | yes | text |  |  |  |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `cm_accessprofile_id` | numeric(10,0) | no | identifier |  |  | → [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `ad_role_id` | numeric(10,0) | no | identifier |  |  | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `cm_accesslistrole_uu` | character varying(36) | yes | text |  |  |  |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `cm_media_id` | numeric(10,0) | no | identifier |  |  | → [CM_MEDIA](../../source/data-model/cm/cm_media.md) |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `cm_accessprofile_id` | numeric(10,0) | no | identifier |  |  | → [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `cm_accessmedia_uu` | character varying(36) | yes | text |  |  |  |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `cm_accessprofile_id` | numeric(10,0) | no | identifier |  |  | → [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `cm_newschannel_id` | numeric(10,0) | no | identifier |  |  | → [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `cm_accessnewschannel_uu` | character varying(36) | yes | text |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `cm_accessprofile_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `isexclude` | character(1) | no | text |  |  | check `isexclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `cm_accessprofile_uu` | character varying(36) | yes | text |  |  |  |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `cm_accessprofile_id` | numeric(10,0) | no | identifier |  |  | → [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `cm_cstage_id` | numeric(10,0) | no | identifier |  |  | → [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `cm_accessstage_uu` | character varying(36) | yes | text |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `cm_ad_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `cm_ad_cat_id` | numeric(10,0) | no | identifier |  |  | → [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `cm_media_id` | numeric(10,0) | no | identifier |  |  | → [CM_MEDIA](../../source/data-model/cm/cm_media.md) |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `targeturl` | character varying(120) | yes | text |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `target_frame` | character varying(20) | no | text |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `actualclick` | numeric(10,0) | no | number |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `maxclick` | numeric(10,0) | no | number |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `actualimpression` | numeric(10,0) | no | number |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `maximpression` | numeric(10,0) | no | number |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `startimpression` | numeric(10,0) | no | number |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `startdate` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `enddate` | timestamp without time zone | yes | timestamp |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `contenthtml` | character varying(2000) | yes | text |  |  |  |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `isadflag` | character(1) | no | text |  |  | check `isadflag = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `islogged` | character(1) | no | text |  |  | check `islogged = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `cm_ad_uu` | character varying(36) | yes | text |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `cm_ad_cat_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `cm_ad_cat_uu` | character varying(36) | yes | text |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `cm_broadcastserver_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `ip_address` | character varying(20) | no | text |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `lastsynchronized` | timestamp without time zone | yes | timestamp |  |  |  |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `cm_webproject_id` | numeric(10,0) | yes | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `cm_broadcastserver_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `cm_chat_id` | numeric(10,0) | no | identifier | Chat | Chat or discussion thread |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `description` | character varying(255) | no | text | Description | Optional short description of the record |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `confidentialtype` | character(1) | no | code | Confidentiality | Type of Confidentiality | `A` = Public Information; `C` = Partner Confidential; `I` = Internal; `P` = Private Information |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `cm_chattype_id` | numeric(10,0) | yes | identifier | Chat Type | Type of discussion / chat | → [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `moderationtype` | character(1) | yes | code | Moderation Type | Type of moderation | `A` = After Publishing; `B` = Before Publishing; `N` = Not moderated |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `cm_chat_uu` | character varying(36) | yes | text | CM_Chat_UU | CM_Chat_UU |  |
| [CM_CHAT](../../source/data-model/cm/cm_chat.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `cm_chatentry_id` | numeric(10,0) | no | identifier | Chat Entry | Individual Chat / Discussion Entry |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `cm_chat_id` | numeric(10,0) | no | identifier | Chat | Chat or discussion thread | → [CM_CHAT](../../source/data-model/cm/cm_chat.md) |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `confidentialtype` | character(1) | no | code | Confidentiality | Type of Confidentiality | `A` = Public Information; `C` = Partner Confidential; `I` = Internal; `P` = Private Information |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `characterdata` | text | yes | text | Character Data | Long Character Field |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `cm_chatentryparent_id` | numeric(10,0) | yes | identifier | Chat Entry Parent | Link to direct Parent | → [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `cm_chatentrygrandparent_id` | numeric(10,0) | yes | identifier | Chat Entry Grandparent | Link to Grand Parent (root level) | → [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `chatentrytype` | character(1) | no | code | Chat Entry Type | Type of Chat/Forum Entry | `F` = Forum (threaded); `N` = Note (flat); `W` = Wiki |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `moderatorstatus` | character(1) | yes | code | Moderation Status | Status of Moderation | `N` = Not Displayed; `P` = Published; `R` = To be reviewed; `S` = Suspicious |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `subject` | character varying(255) | yes | text | Subject | Email Message Subject |  |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `cm_chatentry_uu` | character varying(36) | yes | text | CM_ChatEntry_UU | CM_ChatEntry_UU |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `cm_chattype_id` | numeric(10,0) | no | identifier | Chat Type | Type of discussion / chat |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `moderationtype` | character(1) | yes | code | Moderation Type | Type of moderation | `A` = After Publishing; `B` = Before Publishing; `N` = Not moderated |
| [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) | `cm_chattype_uu` | character varying(36) | yes | text | CM_ChatType_UU | CM_ChatType_UU |  |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `cm_chattype_id` | numeric(10,0) | no | identifier | Chat Type | Type of discussion / chat | → [CM_CHATTYPE](../../source/data-model/cm/cm_chattype.md) |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N`<br>check `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CHATTYPEUPDATE](../../source/data-model/cm/cm_chattypeupdate.md) | `cm_chattypeupdate_uu` | character varying(36) | yes | text | CM_ChatTypeUpdate_UU | CM_ChatTypeUpdate_UU |  |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `cm_chat_id` | numeric(10,0) | no | identifier | Chat | Chat or discussion thread | → [CM_CHAT](../../source/data-model/cm/cm_chat.md) |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `isselfservice` | character(1) | no | flag | Self-Service | This is a Self-Service entry or this entry can be changed via Self-Service | `Y`, `N`<br>check `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CHATUPDATE](../../source/data-model/cm/cm_chatupdate.md) | `cm_chatupdate_uu` | character varying(36) | yes | text | CM_ChatUpdate_UU | CM_ChatUpdate_UU |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `cm_container_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `description` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `cm_template_id` | numeric(10,0) | yes | identifier |  |  | → [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `title` | character varying(60) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `notice` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `containertype` | character(1) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `containerlinkurl` | character varying(60) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `relativeurl` | character varying(120) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `priority` | numeric(10,0) | yes | number |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `isindexed` | character(1) | no | text |  |  | check `isindexed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `issecure` | character(1) | no | text |  |  | check `issecure = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_robotstag` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_author` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_copyright` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_content` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_description` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_keywords` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_publisher` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `structurexml` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `containerxml` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `cm_containerlink_id` | numeric(10,0) | yes | identifier |  |  | → [CM_CONTAINER](../../source/data-model/cm/cm_container.md) |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `issummary` | character(1) | no | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `meta_language` | character(2) | yes | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `isvalid` | character(1) | no | text |  |  |  |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `cm_container_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `cm_containerttable_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `cm_container_id` | numeric(10,0) | no | identifier |  |  | → [CM_CONTAINER](../../source/data-model/cm/cm_container.md) |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `cm_templatetable_id` | numeric(10,0) | no | identifier |  |  | → [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `record_id` | numeric(10,0) | yes | identifier |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `whereclause` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `otherclause` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `cm_containerttable_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `cm_container_element_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `cm_container_id` | numeric(10,0) | no | identifier |  |  | → [CM_CONTAINER](../../source/data-model/cm/cm_container.md) |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `contenthtml` | text | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `isvalid` | character(1) | no | text |  |  |  |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `cm_container_element_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `cm_container_element_id` | numeric(10,0) | no | identifier |  |  | → [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `contenthtml` | text | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `cm_container_element_trl_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `cm_container_id` | numeric(10,0) | no | identifier |  |  | → [CM_CONTAINER](../../source/data-model/cm/cm_container.md) |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `title` | character varying(60) | yes | text |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `meta_description` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `meta_keywords` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `structurexml` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `containerxml` | character varying(2000) | yes | text |  |  |  |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `cm_container_trl_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `cm_container_url_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `cm_container_id` | numeric(10,0) | no | identifier |  |  | → [CM_CONTAINER](../../source/data-model/cm/cm_container.md) |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `checked` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `status` | character(2) | no | text |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `last_result` | character varying(2000) | no | text |  |  |  |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `cm_container_url_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `cm_cstage_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `description` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `cm_template_id` | numeric(10,0) | yes | identifier |  |  | → [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `title` | character varying(60) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `notice` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `containertype` | character(1) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `containerlinkurl` | character varying(60) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `relativeurl` | character varying(120) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `priority` | numeric(10,0) | yes | number |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `isindexed` | character(1) | no | text |  |  | check `isindexed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `issecure` | character(1) | no | text |  |  | check `issecure = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_robotstag` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_author` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_copyright` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_content` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_description` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_keywords` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_publisher` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `structurexml` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `containerxml` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `cm_cstagelink_id` | numeric(10,0) | yes | identifier |  |  | → [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `ismodified` | character(1) | no | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `processing` | character(1) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `issummary` | character(1) | no | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `meta_language` | character(2) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `isvalid` | character(1) | yes | text |  |  |  |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `cm_cstage_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `cm_cstagettable_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `cm_cstage_id` | numeric(10,0) | no | identifier |  |  | → [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `cm_templatetable_id` | numeric(10,0) | no | identifier |  |  | → [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `record_id` | numeric(10,0) | yes | identifier |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `whereclause` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `otherclause` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `cm_cstagettable_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `cm_cstage_element_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `cm_cstage_id` | numeric(10,0) | no | identifier |  |  | → [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `contenthtml` | text | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `isvalid` | character(1) | no | text |  |  |  |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `cm_cstage_element_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `cm_cstage_element_id` | numeric(10,0) | no | identifier |  |  | → [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `contenthtml` | text | yes | text |  |  |  |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `cm_cstage_element_trl_uu` | character varying(36) | yes | text |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `cm_cstage_id` | numeric(10,0) | no | identifier |  |  | → [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `title` | character varying(60) | yes | text |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `meta_description` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `meta_keywords` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `structurexml` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `containerxml` | character varying(2000) | yes | text |  |  |  |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `cm_cstage_trl_uu` | character varying(36) | yes | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `cm_media_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `mediatype` | character(3) | yes | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `issummary` | character(1) | no | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `ad_image_id` | numeric(10,0) | yes | identifier |  |  | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `contenttext` | text | yes | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `directdeploy` | character(1) | yes | text |  |  |  |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `cm_media_uu` | character varying(36) | yes | text |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `cm_mediadeploy_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `cm_media_server_id` | numeric(10,0) | no | identifier |  |  | → [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `cm_media_id` | numeric(10,0) | no | identifier |  |  | → [CM_MEDIA](../../source/data-model/cm/cm_media.md) |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `isdeployed` | character(1) | no | text |  |  | check `isdeployed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `lastsynchronized` | timestamp without time zone | yes | timestamp |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `cm_mediadeploy_uu` | character varying(36) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `cm_media_server_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `ispassive` | character(1) | no | text |  |  | check `ispassive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `url` | character varying(120) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `ip_address` | character varying(20) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `username` | character varying(40) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `password` | character varying(40) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `folder` | character varying(60) | yes | text |  |  |  |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `cm_media_server_uu` | character varying(36) | yes | text |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `cm_newschannel_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `description` | character varying(2000) | no | text |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `ad_language` | character varying(6) | yes | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `link` | character varying(255) | yes | text |  |  |  |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `cm_newschannel_uu` | character varying(36) | yes | text |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `cm_newsitem_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `cm_newschannel_id` | numeric(10,0) | no | identifier |  |  | → [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `title` | character varying(255) | yes | text |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `author` | character varying(255) | yes | text |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `linkurl` | character varying(120) | yes | text |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `pubdate` | timestamp without time zone | yes | timestamp |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `contenthtml` | text | yes | text |  |  |  |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `cm_newsitem_uu` | character varying(36) | yes | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `cm_template_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `cm_webproject_id` | numeric(10,0) | yes | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `value` | character varying(40) | no | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `isinclude` | character(1) | no | text |  |  | check `isinclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `isusead` | character(1) | no | text |  |  | check `isusead = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `isnews` | character(1) | no | text |  |  | check `isnews = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `elements` | character varying(2000) | yes | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `templatexst` | text | yes | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `issummary` | character(1) | no | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `isvalid` | character(1) | no | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `processing` | character(1) | yes | text |  |  |  |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `cm_template_uu` | character varying(36) | yes | text |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `cm_templatetable_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `cm_template_id` | numeric(10,0) | no | identifier |  |  | → [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `ad_table_id` | numeric(10,0) | no | identifier |  |  | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `whereclause` | character varying(2000) | yes | text |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `otherclause` | character varying(2000) | yes | text |  |  |  |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `cm_templatetable_uu` | character varying(36) | yes | text |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `cm_ad_cat_id` | numeric(10,0) | no | identifier |  |  | → [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `cm_template_id` | numeric(10,0) | no | identifier |  |  | → [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `cm_template_ad_cat_uu` | character varying(36) | yes | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `meta_copyright` | character varying(2000) | no | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `meta_publisher` | character varying(2000) | no | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `meta_robotstag` | character varying(2000) | no | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `meta_author` | character varying(2000) | no | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `meta_content` | character varying(2000) | no | text |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `ad_treecmc_id` | numeric(10,0) | no | identifier |  |  | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `ad_treecms_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `ad_treecmm_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `ad_treecmt_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `cm_webproject_uu` | character varying(36) | yes | text |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `cm_webproject_domain_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `cm_webproject_id` | numeric(10,0) | no | identifier |  |  | → [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `cm_container_id` | numeric(10,0) | yes | identifier |  |  | → [CM_CONTAINER](../../source/data-model/cm/cm_container.md) |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `fqdn` | character varying(120) | no | text |  |  |  |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `cm_webproject_domain_uu` | character varying(36) | yes | text |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `cm_wikitoken_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `name` | character varying(60) | no | text |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `description` | character varying(255) | yes | text |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `tokentype` | character(1) | no | text |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `selectclause` | character varying(2000) | yes | text |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `ad_table_id` | numeric(10,0) | yes | identifier |  |  | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `whereclause` | character varying(2000) | yes | text |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `macro` | character varying(2000) | yes | text |  |  |  |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `cm_wikitoken_uu` | character varying(36) | yes | text |  |  |  |
