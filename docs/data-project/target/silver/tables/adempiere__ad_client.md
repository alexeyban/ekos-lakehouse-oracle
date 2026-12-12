---
title: "ADEMPIERE__AD_CLIENT"
order: 219
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.7fd72f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_CLIENT

The silver table `silver_ADEMPIERE.AD_CLIENT` holds the source table `ADEMPIERE.AD_CLIENT` cleaned and typed for use: 42 column(s) checked by 28 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_CLIENT](../../../source/data-model/ad/ad_client.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_CLIENT` |
| Relation | `silver_ADEMPIERE.AD_CLIENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_CLIENT.sql` |
| Materialized | table |
| Key | AD_CLIENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../../source/data-model/ad/ad_client.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_CLIENT.AD_ORG_ID](../../../source/data-model/ad/ad_client.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_CLIENT.ISACTIVE](../../../source/data-model/ad/ad_client.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_CLIENT.CREATED](../../../source/data-model/ad/ad_client.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_CLIENT.CREATEDBY](../../../source/data-model/ad/ad_client.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_CLIENT.UPDATED](../../../source/data-model/ad/ad_client.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_CLIENT.UPDATEDBY](../../../source/data-model/ad/ad_client.md) | `bronze."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.AD_CLIENT.VALUE](../../../source/data-model/ad/ad_client.md) | `bronze."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_CLIENT.NAME](../../../source/data-model/ad/ad_client.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_CLIENT.DESCRIPTION](../../../source/data-model/ad/ad_client.md) | `bronze."description"` |
| `SMTPHOST` | `varchar` |  | [ADEMPIERE.AD_CLIENT.SMTPHOST](../../../source/data-model/ad/ad_client.md) | `bronze."smtphost"` |
| `REQUESTEMAIL` | `varchar` |  | [ADEMPIERE.AD_CLIENT.REQUESTEMAIL](../../../source/data-model/ad/ad_client.md) | `bronze."requestemail"` |
| `REQUESTUSER` | `varchar` |  | [ADEMPIERE.AD_CLIENT.REQUESTUSER](../../../source/data-model/ad/ad_client.md) | `bronze."requestuser"` |
| `REQUESTUSERPW` | `varchar` |  | [ADEMPIERE.AD_CLIENT.REQUESTUSERPW](../../../source/data-model/ad/ad_client.md) | `bronze."requestuserpw"` |
| `REQUESTFOLDER` | `varchar` |  | [ADEMPIERE.AD_CLIENT.REQUESTFOLDER](../../../source/data-model/ad/ad_client.md) | `bronze."requestfolder"` |
| `AD_LANGUAGE` | `varchar` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_CLIENT.AD_LANGUAGE](../../../source/data-model/ad/ad_client.md) | `bronze."ad_language"` |
| `ISMULTILINGUALDOCUMENT` | `boolean` | not_null | [ADEMPIERE.AD_CLIENT.ISMULTILINGUALDOCUMENT](../../../source/data-model/ad/ad_client.md) | `CASE bronze."ismultilingualdocument" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSMTPAUTHORIZATION` | `boolean` | not_null | [ADEMPIERE.AD_CLIENT.ISSMTPAUTHORIZATION](../../../source/data-model/ad/ad_client.md) | `CASE bronze."issmtpauthorization" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSEBETAFUNCTIONS` | `boolean` | not_null | [ADEMPIERE.AD_CLIENT.ISUSEBETAFUNCTIONS](../../../source/data-model/ad/ad_client.md) | `CASE bronze."isusebetafunctions" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LDAPQUERY` | `varchar` |  | [ADEMPIERE.AD_CLIENT.LDAPQUERY](../../../source/data-model/ad/ad_client.md) | `bronze."ldapquery"` |
| `MODELVALIDATIONCLASSES` | `varchar` |  | [ADEMPIERE.AD_CLIENT.MODELVALIDATIONCLASSES](../../../source/data-model/ad/ad_client.md) | `bronze."modelvalidationclasses"` |
| `AUTOARCHIVE` | `varchar` | not_null, accepted values `1` All (Reports, Documents), `2` Documents, `3` External Documents, `N` None | [ADEMPIERE.AD_CLIENT.AUTOARCHIVE](../../../source/data-model/ad/ad_client.md) | `bronze."autoarchive"` |
| `MMPOLICY` | `varchar` | not_null, accepted values `F` FiFo, `L` LiFo | [ADEMPIERE.AD_CLIENT.MMPOLICY](../../../source/data-model/ad/ad_client.md) | `bronze."mmpolicy"` |
| `EMAILTEST` | `varchar` |  | [ADEMPIERE.AD_CLIENT.EMAILTEST](../../../source/data-model/ad/ad_client.md) | `bronze."emailtest"` |
| `ISSERVEREMAIL` | `varchar` |  | [ADEMPIERE.AD_CLIENT.ISSERVEREMAIL](../../../source/data-model/ad/ad_client.md) | `bronze."isserveremail"` |
| `DOCUMENTDIR` | `varchar` |  | [ADEMPIERE.AD_CLIENT.DOCUMENTDIR](../../../source/data-model/ad/ad_client.md) | `bronze."documentdir"` |
| `ISPOSTIMMEDIATE` | `boolean` | not_null | [ADEMPIERE.AD_CLIENT.ISPOSTIMMEDIATE](../../../source/data-model/ad/ad_client.md) | `CASE bronze."ispostimmediate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCOSTIMMEDIATE` | `varchar` | not_null | [ADEMPIERE.AD_CLIENT.ISCOSTIMMEDIATE](../../../source/data-model/ad/ad_client.md) | `bronze."iscostimmediate"` |
| `STOREATTACHMENTSONFILESYSTEM` | `varchar` | not_null | [ADEMPIERE.AD_CLIENT.STOREATTACHMENTSONFILESYSTEM](../../../source/data-model/ad/ad_client.md) | `bronze."storeattachmentsonfilesystem"` |
| `WINDOWSATTACHMENTPATH` | `varchar` |  | [ADEMPIERE.AD_CLIENT.WINDOWSATTACHMENTPATH](../../../source/data-model/ad/ad_client.md) | `bronze."windowsattachmentpath"` |
| `UNIXATTACHMENTPATH` | `varchar` |  | [ADEMPIERE.AD_CLIENT.UNIXATTACHMENTPATH](../../../source/data-model/ad/ad_client.md) | `bronze."unixattachmentpath"` |
| `STOREARCHIVEONFILESYSTEM` | `varchar` | not_null | [ADEMPIERE.AD_CLIENT.STOREARCHIVEONFILESYSTEM](../../../source/data-model/ad/ad_client.md) | `bronze."storearchiveonfilesystem"` |
| `WINDOWSARCHIVEPATH` | `varchar` |  | [ADEMPIERE.AD_CLIENT.WINDOWSARCHIVEPATH](../../../source/data-model/ad/ad_client.md) | `bronze."windowsarchivepath"` |
| `UNIXARCHIVEPATH` | `varchar` |  | [ADEMPIERE.AD_CLIENT.UNIXARCHIVEPATH](../../../source/data-model/ad/ad_client.md) | `bronze."unixarchivepath"` |
| `ISUSEASP` | `boolean` | not_null | [ADEMPIERE.AD_CLIENT.ISUSEASP](../../../source/data-model/ad/ad_client.md) | `CASE bronze."isuseasp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_REPLICATIONSTRATEGY_ID` | `bigint` | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID" | [ADEMPIERE.AD_CLIENT.AD_REPLICATIONSTRATEGY_ID](../../../source/data-model/ad/ad_client.md) | `bronze."ad_replicationstrategy_id"` |
| `AD_CLIENT_UU` | `varchar` |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_UU](../../../source/data-model/ad/ad_client.md) | `bronze."ad_client_uu"` |
| `AD_PASSWORDRULE_ID` | `bigint` | relationships → ADEMPIERE__AD_PASSWORDRULE."AD_PASSWORDRULE_ID" | [ADEMPIERE.AD_CLIENT.AD_PASSWORDRULE_ID](../../../source/data-model/ad/ad_client.md) | `bronze."ad_passwordrule_id"` |
| `ISSECURESMTP` | `boolean` | not_null | [ADEMPIERE.AD_CLIENT.ISSECURESMTP](../../../source/data-model/ad/ad_client.md) | `CASE bronze."issecuresmtp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SMTPPORT` | `bigint` |  | [ADEMPIERE.AD_CLIENT.SMTPPORT](../../../source/data-model/ad/ad_client.md) | `bronze."smtpport"` |
| `LOGINPREFIX` | `varchar` |  | [ADEMPIERE.AD_CLIENT.LOGINPREFIX](../../../source/data-model/ad/ad_client.md) | `bronze."loginprefix"` |
| `AUTHENTICATIONTYPE` | `varchar` | not_null, accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only | [ADEMPIERE.AD_CLIENT.AUTHENTICATIONTYPE](../../../source/data-model/ad/ad_client.md) | `bronze."authenticationtype"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | unique | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGU_ADCLIENT |
| `ISMULTILINGUALDOCUMENT` | not_null | not-null | the source column is NOT NULL |
| `ISSMTPAUTHORIZATION` | not_null | not-null | the source column is NOT NULL |
| `ISUSEBETAFUNCTIONS` | not_null | not-null | the source column is NOT NULL |
| `AUTOARCHIVE` | not_null | not-null | the source column is NOT NULL |
| `AUTOARCHIVE` | accepted values `1` All (Reports, Documents), `2` Documents, `3` External Documents, `N` None | code-list | the application model's list (code-declared; the dictionary can add values) |
| `MMPOLICY` | not_null | not-null | the source column is NOT NULL |
| `MMPOLICY` | accepted values `F` FiFo, `L` LiFo | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISPOSTIMMEDIATE` | not_null | not-null | the source column is NOT NULL |
| `ISCOSTIMMEDIATE` | not_null | not-null | the source column is NOT NULL |
| `STOREATTACHMENTSONFILESYSTEM` | not_null | not-null | the source column is NOT NULL |
| `STOREARCHIVEONFILESYSTEM` | not_null | not-null | the source column is NOT NULL |
| `ISUSEASP` | not_null | not-null | the source column is NOT NULL |
| `AD_REPLICATIONSTRATEGY_ID` | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID" | foreign-key | foreign key ADREPLICATIONSTRATEGY_ADCLIENT |
| `AD_PASSWORDRULE_ID` | relationships → ADEMPIERE__AD_PASSWORDRULE."AD_PASSWORDRULE_ID" | foreign-key | foreign key ADPASSWORDRULE_ADCLIENT |
| `ISSECURESMTP` | not_null | not-null | the source column is NOT NULL |
| `AUTHENTICATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `AUTHENTICATIONTYPE` | accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_CLIENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_CLIENT') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "SMTPHOST",
    "REQUESTEMAIL",
    "REQUESTUSER",
    "REQUESTUSERPW",
    "REQUESTFOLDER",
    "AD_LANGUAGE",
    case "ISMULTILINGUALDOCUMENT" when 'Y' then true when 'N' then false end as "ISMULTILINGUALDOCUMENT",
    case "ISSMTPAUTHORIZATION" when 'Y' then true when 'N' then false end as "ISSMTPAUTHORIZATION",
    case "ISUSEBETAFUNCTIONS" when 'Y' then true when 'N' then false end as "ISUSEBETAFUNCTIONS",
    "LDAPQUERY",
    "MODELVALIDATIONCLASSES",
    "AUTOARCHIVE",
    "MMPOLICY",
    "EMAILTEST",
    "ISSERVEREMAIL",
    "DOCUMENTDIR",
    case "ISPOSTIMMEDIATE" when 'Y' then true when 'N' then false end as "ISPOSTIMMEDIATE",
    "ISCOSTIMMEDIATE",
    "STOREATTACHMENTSONFILESYSTEM",
    "WINDOWSATTACHMENTPATH",
    "UNIXATTACHMENTPATH",
    "STOREARCHIVEONFILESYSTEM",
    "WINDOWSARCHIVEPATH",
    "UNIXARCHIVEPATH",
    case "ISUSEASP" when 'Y' then true when 'N' then false end as "ISUSEASP",
    "AD_REPLICATIONSTRATEGY_ID",
    "AD_CLIENT_UU",
    "AD_PASSWORDRULE_ID",
    case "ISSECURESMTP" when 'Y' then true when 'N' then false end as "ISSECURESMTP",
    "SMTPPORT",
    "LOGINPREFIX",
    "AUTHENTICATIONTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
