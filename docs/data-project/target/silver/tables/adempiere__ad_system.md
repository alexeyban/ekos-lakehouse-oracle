---
title: "ADEMPIERE__AD_SYSTEM"
order: 362
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5c3310
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_SYSTEM

The silver table `silver_ADEMPIERE.AD_SYSTEM` holds the source table `ADEMPIERE.AD_SYSTEM` cleaned and typed for use: 43 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_SYSTEM](../../../source/data-model/ad/ad_system.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_SYSTEM` |
| Relation | `silver_ADEMPIERE.AD_SYSTEM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_SYSTEM.sql` |
| Materialized | table |
| Key | AD_SYSTEM_ID, AD_CLIENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_SYSTEM_ID` | `bigint` | not_null | [ADEMPIERE.AD_SYSTEM.AD_SYSTEM_ID](../../../source/data-model/ad/ad_system.md) | `bronze."ad_system_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_SYSTEM.AD_CLIENT_ID](../../../source/data-model/ad/ad_system.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_SYSTEM.AD_ORG_ID](../../../source/data-model/ad/ad_system.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_SYSTEM.ISACTIVE](../../../source/data-model/ad/ad_system.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SYSTEM.CREATED](../../../source/data-model/ad/ad_system.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SYSTEM.CREATEDBY](../../../source/data-model/ad/ad_system.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SYSTEM.UPDATED](../../../source/data-model/ad/ad_system.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SYSTEM.UPDATEDBY](../../../source/data-model/ad/ad_system.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_SYSTEM.NAME](../../../source/data-model/ad/ad_system.md) | `bronze."name"` |
| `USERNAME` | `varchar` | not_null | [ADEMPIERE.AD_SYSTEM.USERNAME](../../../source/data-model/ad/ad_system.md) | `bronze."username"` |
| `INFO` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.INFO](../../../source/data-model/ad/ad_system.md) | `bronze."info"` |
| `VERSION` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.VERSION](../../../source/data-model/ad/ad_system.md) | `bronze."version"` |
| `RELEASENO` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.RELEASENO](../../../source/data-model/ad/ad_system.md) | `bronze."releaseno"` |
| `SUPPORTUNITS` | `bigint` |  | [ADEMPIERE.AD_SYSTEM.SUPPORTUNITS](../../../source/data-model/ad/ad_system.md) | `bronze."supportunits"` |
| `PASSWORD` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.PASSWORD](../../../source/data-model/ad/ad_system.md) | `bronze."password"` |
| `REPLICATIONTYPE` | `varchar` | not_null, accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | [ADEMPIERE.AD_SYSTEM.REPLICATIONTYPE](../../../source/data-model/ad/ad_system.md) | `bronze."replicationtype"` |
| `IDRANGESTART` | `decimal(38,10)` |  | [ADEMPIERE.AD_SYSTEM.IDRANGESTART](../../../source/data-model/ad/ad_system.md) | `bronze."idrangestart"` |
| `IDRANGEEND` | `decimal(38,10)` |  | [ADEMPIERE.AD_SYSTEM.IDRANGEEND](../../../source/data-model/ad/ad_system.md) | `bronze."idrangeend"` |
| `LDAPHOST` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.LDAPHOST](../../../source/data-model/ad/ad_system.md) | `bronze."ldaphost"` |
| `CUSTOMPREFIX` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.CUSTOMPREFIX](../../../source/data-model/ad/ad_system.md) | `bronze."customprefix"` |
| `ISJUSTMIGRATED` | `boolean` |  | [ADEMPIERE.AD_SYSTEM.ISJUSTMIGRATED](../../../source/data-model/ad/ad_system.md) | `CASE bronze."isjustmigrated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DBINSTANCE` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.DBINSTANCE](../../../source/data-model/ad/ad_system.md) | `bronze."dbinstance"` |
| `DBADDRESS` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.DBADDRESS](../../../source/data-model/ad/ad_system.md) | `bronze."dbaddress"` |
| `NOPROCESSORS` | `bigint` |  | [ADEMPIERE.AD_SYSTEM.NOPROCESSORS](../../../source/data-model/ad/ad_system.md) | `bronze."noprocessors"` |
| `SUMMARY` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.SUMMARY](../../../source/data-model/ad/ad_system.md) | `bronze."summary"` |
| `ENCRYPTIONKEY` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.ENCRYPTIONKEY](../../../source/data-model/ad/ad_system.md) | `bronze."encryptionkey"` |
| `LDAPDOMAIN` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.LDAPDOMAIN](../../../source/data-model/ad/ad_system.md) | `bronze."ldapdomain"` |
| `ISAUTOERRORREPORT` | `boolean` | not_null | [ADEMPIERE.AD_SYSTEM.ISAUTOERRORREPORT](../../../source/data-model/ad/ad_system.md) | `CASE bronze."isautoerrorreport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.AD_SYSTEM.RECORD_ID](../../../source/data-model/ad/ad_system.md) | `bronze."record_id"` |
| `SUPPORTEXPDATE` | `timestamp(6)` |  | [ADEMPIERE.AD_SYSTEM.SUPPORTEXPDATE](../../../source/data-model/ad/ad_system.md) | `bronze."supportexpdate"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_SYSTEM.PROCESSING](../../../source/data-model/ad/ad_system.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SUPPORTEMAIL` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.SUPPORTEMAIL](../../../source/data-model/ad/ad_system.md) | `bronze."supportemail"` |
| `ISALLOWSTATISTICS` | `boolean` | not_null | [ADEMPIERE.AD_SYSTEM.ISALLOWSTATISTICS](../../../source/data-model/ad/ad_system.md) | `CASE bronze."isallowstatistics" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `STATISTICSINFO` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.STATISTICSINFO](../../../source/data-model/ad/ad_system.md) | `bronze."statisticsinfo"` |
| `PROFILEINFO` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.PROFILEINFO](../../../source/data-model/ad/ad_system.md) | `bronze."profileinfo"` |
| `OLDNAME` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.OLDNAME](../../../source/data-model/ad/ad_system.md) | `bronze."oldname"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.DESCRIPTION](../../../source/data-model/ad/ad_system.md) | `bronze."description"` |
| `SYSTEMSTATUS` | `varchar` | not_null, accepted values `E` Evaluation, `I` Implementation, `P` Production | [ADEMPIERE.AD_SYSTEM.SYSTEMSTATUS](../../../source/data-model/ad/ad_system.md) | `bronze."systemstatus"` |
| `ISFAILONMISSINGMODELVALIDATOR` | `boolean` | not_null | [ADEMPIERE.AD_SYSTEM.ISFAILONMISSINGMODELVALIDATOR](../../../source/data-model/ad/ad_system.md) | `CASE bronze."isfailonmissingmodelvalidator" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LASTBUILDINFO` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.LASTBUILDINFO](../../../source/data-model/ad/ad_system.md) | `bronze."lastbuildinfo"` |
| `ISFAILONBUILDDIFFER` | `boolean` | not_null | [ADEMPIERE.AD_SYSTEM.ISFAILONBUILDDIFFER](../../../source/data-model/ad/ad_system.md) | `CASE bronze."isfailonbuilddiffer" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_SYSTEM_UU` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.AD_SYSTEM_UU](../../../source/data-model/ad/ad_system.md) | `bronze."ad_system_uu"` |
| `LASTMIGRATIONSCRIPTAPPLIED` | `varchar` |  | [ADEMPIERE.AD_SYSTEM.LASTMIGRATIONSCRIPTAPPLIED](../../../source/data-model/ad/ad_system.md) | `bronze."lastmigrationscriptapplied"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_SYSTEM_ID, AD_CLIENT_ID) | primary-key | the source's primary key |
| `AD_SYSTEM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `USERNAME` | not_null | not-null | the source column is NOT NULL |
| `REPLICATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `REPLICATIONTYPE` | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAUTOERRORREPORT` | not_null | not-null | the source column is NOT NULL |
| `ISALLOWSTATISTICS` | not_null | not-null | the source column is NOT NULL |
| `SYSTEMSTATUS` | not_null | not-null | the source column is NOT NULL |
| `SYSTEMSTATUS` | accepted values `E` Evaluation, `I` Implementation, `P` Production | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISFAILONMISSINGMODELVALIDATOR` | not_null | not-null | the source column is NOT NULL |
| `ISFAILONBUILDDIFFER` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_SYSTEM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_SYSTEM') }}
)

select
    "AD_SYSTEM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "USERNAME",
    "INFO",
    "VERSION",
    "RELEASENO",
    "SUPPORTUNITS",
    "PASSWORD",
    "REPLICATIONTYPE",
    "IDRANGESTART",
    "IDRANGEEND",
    "LDAPHOST",
    "CUSTOMPREFIX",
    case "ISJUSTMIGRATED" when 'Y' then true when 'N' then false end as "ISJUSTMIGRATED",
    "DBINSTANCE",
    "DBADDRESS",
    "NOPROCESSORS",
    "SUMMARY",
    "ENCRYPTIONKEY",
    "LDAPDOMAIN",
    case "ISAUTOERRORREPORT" when 'Y' then true when 'N' then false end as "ISAUTOERRORREPORT",
    "RECORD_ID",
    "SUPPORTEXPDATE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "SUPPORTEMAIL",
    case "ISALLOWSTATISTICS" when 'Y' then true when 'N' then false end as "ISALLOWSTATISTICS",
    "STATISTICSINFO",
    "PROFILEINFO",
    "OLDNAME",
    "DESCRIPTION",
    "SYSTEMSTATUS",
    case "ISFAILONMISSINGMODELVALIDATOR" when 'Y' then true when 'N' then false end as "ISFAILONMISSINGMODELVALIDATOR",
    "LASTBUILDINFO",
    case "ISFAILONBUILDDIFFER" when 'Y' then true when 'N' then false end as "ISFAILONBUILDDIFFER",
    "AD_SYSTEM_UU",
    "LASTMIGRATIONSCRIPTAPPLIED",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
